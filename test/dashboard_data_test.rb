require_relative "test_helper"

class DashboardDataTest < Minitest::Test
  def setup
    FileUtils.rm_f(CACHE_FILE)
    FileUtils.rm_f(EVENT_JOURNAL_FILE)
    FileUtils.rm_f(GRADE_OVERRIDES_FILE)
    FileUtils.rm_f(MANUAL_COURSEWORK_FILE)
    FileUtils.rm_f(HIDDEN_COURSES_FILE)
    $dashboard_data = nil
    $last_successful_update = nil
    $last_refresh_error = nil
    $event_journal = { "next_id" => 1, "events" => [] }
  end

  def base_data(overrides = {})
    {
      "profile" => { "short_name" => "Avery" },
      "courses" => [{ "id" => 1, "name" => "Math" }],
      "course_names" => { "1" => "Math" },
      "grades" => [],
      "missing" => [],
      "upcoming" => [],
      "todo" => [],
      "submissions" => {},
      "updated_at" => "2026-09-27T12:00:00Z"
    }.merge(overrides)
  end

  def test_history_reaches_grade_editor_and_average_beyond_first_100
    recent = (1..100).map do |id|
      { "assignment_id" => id, "score" => 8,
        "assignment" => { "id" => id, "course_id" => 1, "points_possible" => 10 } }
    end
    syllabus = { "id" => 101, "name" => "Signed Syllabus", "course_id" => 1, "points_possible" => 5 }
    page_two = { "assignment" => syllabus, "assignment_id" => 101, "score" => 5 }
    next_path = "/api/v1/users/self/graded_submissions?page=2"
    paths = []
    response = lambda do |path|
      paths << path
      rows = case path
             when next_path then [recent.last, page_two]
             when /graded_submissions/ then recent
             when /users\/self\/profile/ then {}
             when /courses\?/ then [{ "id" => 1, "name" => "Drama" }]
             when /\/assignments\?/
               [syllabus.merge("submission" => { "score" => 4, "workflow_state" => "graded" })]
             else []
             end
      headers = {}
      headers["Link"] = "<#{BASE_URL}#{next_path}>; rel=\"next\"" if rows.equal?(recent)
      headers.define_singleton_method(:body) { JSON.generate(rows) }
      headers
    end

    data = nil
    with_replaced_method(self, :canvas_get_response, response) do
      capture_io { data = fetch_dashboard_data }
    end
    assert_includes paths, next_path
    assert_equal 101, data["grades"].length
    assert_equal ["Signed Syllabus"], editable_canvas_submissions(data).filter_map { |s| s.dig("assignment", "name") }
    assert_equal 805, combined_grade_submissions(data, {}).sum { |s| s["score"] }
  end

  def test_course_catalog_fills_gaps_without_replaying_old_grade_notifications
    record = { "id" => 101, "course_id" => 1, "name" => "Signed Syllabus", "points_possible" => 5,
               "submission" => { "score" => 5, "workflow_state" => "graded", "graded_at" => "2026-08-21T12:00:00Z" } }
    zero = record.merge("id" => 102, "submission" => record["submission"].merge("score" => 0))
    catalog = { "assignments" => { "1" => [
      record, zero, record.merge("id" => 103, "published" => false),
      record.merge("id" => 104, "submission" => { "score" => 5, "excused" => true }),
      record.merge("id" => 105, "submission" => { "score" => nil }),
      record.merge("id" => 106, "omit_from_final_grade" => true)
    ] }, "assignments_errors" => {} }
    grades = complete_canvas_grades([], catalog)
    assert_equal [101, 102, 106], grades.map { |s| s["assignment_id"] }
    assert_equal [5, 0], combined_grade_submissions(base_data("grades" => grades), {}).map { |s| s["score"] }
    assert_equal record.dig("submission", "graded_at"), grades.first["graded_at"]
    previous = base_data(catalog)
    current = base_data("grades" => grades)
    assert_empty detect_dashboard_events(previous, current)
    current["grades"][0] = grades.first.merge("score" => 3)
    assert_equal ["grade_changed"], detect_dashboard_events(previous, current).map { |e| e["type"] }
    assert_empty complete_canvas_grades([], catalog.merge("assignments_errors" => { "1" => "offline" }))
  end

  def test_fetch_dashboard_data_aggregates_canvas_responses
    requests = []
    responses = lambda do |path|
      requests << path

      case path
      when "/api/v1/users/self/profile"
        { "short_name" => "Avery" }
      when /\/api\/v1\/courses\?/
        [{ "id" => 1, "name" => "Math" }]
      when /graded_submissions/
        [{ "assignment_id" => 10, "score" => 9 }]
      when /missing_submissions/
        [{ "id" => 11, "course_id" => 1, "name" => "Missing work" }]
      when /upcoming_events/
        [
          { "assignment" => { "id" => 10, "course_id" => 1, "name" => "Quiz" } },
          { "assignment" => { "id" => 12, "course_id" => 1, "name" => "Essay" } }
        ]
      when /planner\/items/
        [
          { "plannable_type" => "planner_note", "plannable_id" => 20 },
          { "plannable_type" => "assignment", "plannable_id" => 21 }
        ]
      when /students\/submissions/
        [
          { "assignment_id" => 10, "workflow_state" => "submitted" },
          { "assignment" => { "id" => 12 }, "workflow_state" => "unsubmitted" }
        ]
      else
        raise "Unexpected request: #{path}"
      end
    end

    data = nil
    with_replaced_method(self, :canvas_get, responses) do
      with_replaced_method(self, :canvas_get_all, ->(path) { path.include?("graded_submissions") ? responses.call(path) : [] }) do
        capture_io { data = fetch_dashboard_data }
      end
    end

    assert_equal [10], data["grades"].map { |grade| grade["assignment_id"] }
    assert_equal "Avery", data.dig("profile", "short_name")
    assert_equal({ "1" => "Math" }, data["course_names"])
    assert_equal [20], data["todo"].map { |item| item["plannable_id"] }
    assert_equal %w[10 12], data.dig("submissions", "1").keys
    assert_equal [], data.dig("modules", "1")
    assert_empty data["modules_errors"]

    submission_request = requests.find { |path| path.include?("students/submissions") }
    assert_includes submission_request, "assignment_ids%5B%5D=10"
    assert_includes submission_request, "assignment_ids%5B%5D=12"
  end

  def test_fetch_continues_when_submission_status_is_unavailable
    responses = lambda do |path|
      case path
      when "/api/v1/users/self/profile" then {}
      when /\/api\/v1\/courses\?/ then [{ "id" => 1, "name" => "Math" }]
      when /graded_submissions|missing_submissions/ then []
      when /upcoming_events/
        [{ "assignment" => { "id" => 10, "course_id" => 1 } }]
      when /planner\/items/ then []
      when /students\/submissions/ then raise "temporary failure"
      end
    end

    data = nil
    with_replaced_method(self, :canvas_get, responses) do
      with_replaced_method(self, :canvas_get_all, ->(_path) { [] }) do
        capture_io { data = fetch_dashboard_data }
      end
    end

    assert_equal({}, data.dig("submissions", "1"))
  end

  def test_cache_round_trip_and_invalid_cache_fallback
    expected = base_data

    capture_io { save_cache(expected) }
    cached = nil
    capture_io { cached = load_cache }
    assert_equal expected, cached

    File.write(CACHE_FILE, "invalid")
    capture_io { cached = load_cache }
    assert_nil cached
  end

  def test_refresh_updates_state_cache_and_event_journal
    initial = base_data
    changed = base_data(
      "updated_at" => "2026-09-27T12:10:00Z",
      "missing" => [{ "id" => 10, "course_id" => 1, "name" => "Quiz" }]
    )

    with_replaced_method(self, :fetch_dashboard_data, -> { initial }) do
      capture_io { refresh_dashboard }
    end

    assert_equal initial, dashboard_data
    assert_empty dashboard_events

    with_replaced_method(self, :fetch_dashboard_data, -> { changed }) do
      capture_io { refresh_dashboard }
    end

    cached = nil
    capture_io { cached = load_cache }
    assert_equal changed, cached
    assert_equal ["assignment_missing"], dashboard_events.map { |event| event["type"] }
    assert_nil dashboard_status[:error]
  end

  def test_initialization_loads_cached_data_and_syncs_grade_reviews_without_recursive_locking
    expected = base_data(
      "grades" => [{
        "assignment_id" => 10, "score" => 6, "graded_at" => "2026-09-27T12:00:00Z",
        "assignment" => { "id" => 10, "course_id" => 1, "name" => "Quiz", "points_possible" => 10 }
      }]
    )
    capture_io do
      save_cache(expected)
      initialize_dashboard_data
    end
    assert_equal expected, dashboard_data
    assert_equal Time.parse(expected["updated_at"]), dashboard_status[:updated_at]
    assert_equal ["Quiz"], unreviewed_grades(load_grade_reviews).map { |entry| entry["name"] }
    refute $data_mutex.locked?
    refute GRADE_REVIEWS_MUTEX.locked?

    update_grade_review(1, 10, score: 6, points_possible: 10, reviewed: "true")
    capture_io { initialize_dashboard_data }
    assert_empty unreviewed_grades(load_grade_reviews)
  end

  def test_initialization_with_no_low_grades_does_not_deadlock
    capture_io do
      save_cache(base_data)
      initialize_dashboard_data
    end
    assert_equal base_data, dashboard_data
    assert_empty unreviewed_grades(load_grade_reviews)
  end

  def test_refresh_publishes_events_after_journal_ids_are_assigned
    $dashboard_data = base_data
    changed = base_data(
      "updated_at" => "2026-09-27T12:10:00Z",
      "missing" => [{ "id" => 10, "course_id" => 1, "name" => "Quiz" }]
    )
    published = nil

    with_replaced_method(self, :fetch_dashboard_data, -> { changed }) do
      with_replaced_method(
        self,
        :publish_home_assistant_events,
        ->(events) { published = deep_copy(events) }
      ) do
        capture_io { refresh_dashboard }
      end
    end

    assert_equal 1, published.length
    assert_equal 1, published.first["id"]
    assert_equal "assignment_missing", published.first["type"]
  end

  def test_refresh_failure_preserves_data_and_records_error
    $dashboard_data = base_data

    with_replaced_method(self, :fetch_dashboard_data, -> { raise "Canvas unavailable" }) do
      capture_io { refresh_dashboard }
    end

    assert_equal "Avery", dashboard_data.dig("profile", "short_name")
    assert_equal "Canvas unavailable", dashboard_status[:error]
  end
end