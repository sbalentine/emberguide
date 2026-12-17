# Changelog

## 1.17.7

- Use a fictional student name in the bundled demo and generated sample data. Existing Canvas accounts and saved grades are unchanged.

## 1.17.6

- Load all pages of Canvas grades and recover older scores from each class’s assignments. The grade editor and dashboard now include work that fell off the first page. Existing scores in the assignment cache do not trigger new-grade alerts.

## 1.17.5

- Keep grade trend points within the A band when extra credit raises the course grade above 100%. The chart tooltip and course summary still show the actual percentage.

## 1.17.4

- Run manual Canvas refreshes in the background so the dashboard stays usable.
- Show refresh progress and the result. Apply updated data when the dashboard is idle and preserve any open edits.

## 1.17.3

- Update the dashboard in place every five minutes from the latest saved Canvas data.
- Defer updates while an editor is open, a to-do draft has unsaved changes, or a form is submitting.
- Preserve expanded next actions and grade lists across background updates.

## 1.17.2

- Give Spark automatic grade categorization the normal 120-second response timeout instead of cutting requests off after 30 seconds.
- Show categorization progress, assignment counts, and the latest error in Spark settings; distinguish slow-response timeouts from offline servers.
- Center perfect-score badges inside green module status labels, with roomier padding and responsive spacing.

## 1.17.1

- Round summed class-header percentages to the nearest whole number, matching grade snapshots and trend headers.
- Keep individual assignment grades at their existing nearest-tenth precision without changing calculations, chart tooltips, or letter-grade thresholds.

## 1.17.0

- Add an off-by-default Spark setting to automatically categorize new and previously uncategorized scored assignments during Canvas refresh.
- Let Spark choose its best match from each weighted class's existing categories and examples, while preserving scores, weights, manual choices, hidden work, and excluded assignments.
- Retry unavailable or invalid classifications on later refreshes without blocking Canvas updates; include the setting in backups.
- Move assignment categories out of titles into compact labels such as Formative Assessments (35%).
- Color category labels by relative course weight using the A-to-F palette: green, blue, yellow, orange, then red; equal weights share a color.

## 1.16.1

- Give course grading settings more breathing room with clearer label spacing, roomier controls, and more readable instructions.
- Keep weighted course grades and trends visible using categorized work when assignments need a category.
- Mark provisional grades with a compact amber indicator linking to the category editor, instead of replacing the grade with a warning.
- Identify provisional grades consistently in daily digests and Spark context; uncategorized work stays excluded until assigned.

## 1.16.0

- Add opt-in per-class category-weighted grading with category selectors for Canvas and manually entered assignments.
- Use weighted course averages consistently in dashboard summaries, cumulative trends, daily digests, and Spark grade context.
- Preserve category choices through Canvas score refreshes and backups; keep total-points grading as the default.
- Exclude zero-weight and empty categories from course averages, count extra credit within its category, and withhold averages with an explicit warning when graded work needs a category.

## 1.15.0

- Show colored plus/minus letter grades consistently across course summaries, assignment scores, grade reviews, modules, the grade editor, and chart tooltips.
- Use 97/94/90 breakpoints for A+/A/A-, repeated for B, C, and D; retain F below 60%.
- Highlight perfect 100% scores with glowing gold badges and a reduced-motion-aware shimmer.

## 1.14.2

- Include zero-point extra-credit scores in grade chart totals, matching the grade snapshot.
- Preserve bonus points posted before the first point-bearing assignment.
- Display current grades with consistent whole-percentage rounding.
- Avoid undefined percentages in extra-credit chart tooltips.

## 1.14.1

- Fix a startup deadlock when loading an existing Canvas cache and synchronizing grade reviews.
- Preserve existing grade review acknowledgments.

## 1.14.0

- Show persistent unreviewed grades below 70% on the dashboard and in both daily email formats.
- Mark assignments reviewed from the dashboard, with an option to undo.
- Keep outstanding grades beyond the recent-grades window, even when they leave later Canvas responses.
- Request another review when a score or points possible changes and the grade remains below 70%.
- Remove review requirements when grades improve to 70% or higher.
- Respect local grade corrections, custom grades, and hidden, excused, omitted, and zero-point work.
- Include grade review history in backups with backward-compatible restores.
