function initializeDashboard(content, visibleGradeCounts) {
  const trendDataElement = content.querySelector("#grade-trend-data");

  if (trendDataElement && window.Chart) {
    const trendData = JSON.parse(trendDataElement.textContent);
    const colors = [
      "#8583ff",
      "#4fd6a0",
      "#ff8a5b",
      "#58a6ff",
      "#ffc96b",
      "#c084fc",
      "#ff7085"
    ];
    const formatNumber = (value) => (
      Number.isInteger(value) ? value.toString() : value.toFixed(1)
    );
    const gradeStyles = getComputedStyle(document.documentElement);
    const gradeColor = (letter) => gradeStyles.getPropertyValue({
      A: "--success", B: "--info", C: "--warning", D: "--orange", F: "--danger"
    }[letter?.[0]] || "--muted").trim();
    const trendTimestamps = trendData.flatMap((course) => (
      course.points.map((point) => point.x)
    ));
    const firstTrendDate = new Date(Math.min(...trendTimestamps));
    const lastTrendDate = new Date(Math.max(...trendTimestamps));
    const trendStart = new Date(
      firstTrendDate.getFullYear(),
      firstTrendDate.getMonth(),
      1
    ).getTime();
    const trendEnd = new Date(
      lastTrendDate.getFullYear(),
      lastTrendDate.getMonth() + 1,
      1
    ).getTime() - 1;
    const trendMonths = [];
    const monthCursor = new Date(trendStart);

    while (monthCursor.getTime() <= trendEnd) {
      trendMonths.push(monthCursor.getTime());
      monthCursor.setMonth(monthCursor.getMonth() + 1);
    }
    const gradeBands = {
      id: "gradeBands",
      beforeDraw(chart) {
        const { ctx, chartArea, scales } = chart;

        if (!chartArea) return;

        const bands = [
          { top: 105, bottom: 90, color: "rgba(79, 214, 160, 0.10)" },
          { top: 90, bottom: 80, color: "rgba(88, 166, 255, 0.07)" },
          { top: 80, bottom: 70, color: "rgba(255, 201, 107, 0.07)" },
          { top: 70, bottom: 60, color: "rgba(255, 138, 91, 0.06)" },
          { top: 60, bottom: 50, color: "rgba(255, 112, 133, 0.06)" }
        ];

        ctx.save();
        bands.forEach((band) => {
          const top = scales.y.getPixelForValue(band.top);
          const bottom = scales.y.getPixelForValue(band.bottom);

          ctx.fillStyle = band.color;
          ctx.fillRect(
            chartArea.left,
            top,
            chartArea.right - chartArea.left,
            bottom - top
          );
        });
        ctx.restore();
      }
    };

    content.querySelectorAll("[data-grade-trend-index]").forEach((canvas) => {
      const index = Number(canvas.dataset.gradeTrendIndex);
      const course = trendData[index];
      const color = colors[index % colors.length];

      new Chart(canvas, {
        type: "line",
        data: {
          datasets: [{
            label: course.label,
            // Keep extra-credit totals in the tooltip and plot them within the A band.
            data: course.points.map((point) => ({ ...point, plotY: Math.min(point.y, 100) })),
            parsing: { yAxisKey: "plotY" },
            borderColor: color,
            backgroundColor: color,
            borderWidth: 2.5,
            pointRadius(context) {
              const points = context.dataset.data;
              const index = context.dataIndex;

              if (index === 0) return 3;

              return points[index].y === points[index - 1].y ? 0 : 3;
            },
            pointHoverRadius: 5,
            pointHitRadius: 12,
            pointBorderColor: "#121020",
            pointBorderWidth: 2,
            tension: 0.3
          }]
        },
        plugins: [gradeBands],
        options: {
          responsive: true,
          maintainAspectRatio: false,
          interaction: {
            mode: "nearest",
            intersect: false
          },
          plugins: {
            legend: {
              display: false
            },
            tooltip: {
              displayColors: false,
              footerColor(context) {
                return gradeColor(context.tooltip.dataPoints?.[0]?.raw.letter);
              },
              filter(context) {
                const points = context.dataset.data;
                const index = context.dataIndex;

                return index === 0 || points[index].y !== points[index - 1].y;
              },
              callbacks: {
                labelTextColor(context) {
                  return gradeColor(context.raw.assignment_letter);
                },
                title(items) {
                  const point = items[0]?.raw;

                  if (!point?.x) return "";

                  return new Date(point.x).toLocaleDateString(
                    undefined,
                    { month: "short", day: "numeric", year: "numeric" }
                  );
                },
                label(context) {
                  const point = context.raw;
                  const assignmentPercentage = point.points_possible > 0
                    ? ` (${formatNumber((point.score / point.points_possible) * 100)}% · ${point.assignment_letter})`
                    : "";

                  return [
                    point.assignment,
                    `Assignment: ${formatNumber(point.score)}/${formatNumber(point.points_possible)} pts${assignmentPercentage}`
                  ];
                },
                footer(items) {
                  const point = items[0]?.raw;
                  if (!point) return "";

                  return [
                    `Course grade: ${formatNumber(point.y)}% · ${point.letter}`,
                    `Running total: ${formatNumber(point.earned)}/${formatNumber(point.possible)} pts`
                  ];
                }
              }
            }
          },
          scales: {
            x: {
              type: "linear",
              display: true,
              min: trendStart,
              max: trendEnd,
              afterBuildTicks(axis) {
                axis.ticks = trendMonths.map((value) => ({
                  value
                }));
              },
              border: {
                display: false
              },
              grid: {
                display: false
              },
              ticks: {
                color: "#77748d",
                maxRotation: 0,
                padding: 6,
                font: {
                  size: 9,
                  weight: "600"
                },
                callback(value) {
                  return new Date(value).toLocaleDateString(
                    undefined,
                    { month: "short" }
                  );
                }
              }
            },
            y: {
              display: true,
              min: 50,
              max: 105,
              afterBuildTicks(axis) {
                axis.ticks = [55, 65, 75, 85, 95].map((value) => ({
                  value
                }));
              },
              border: {
                display: false
              },
              grid: {
                color: "rgba(174, 171, 209, 0.12)",
                drawTicks: false
              },
              ticks: {
                color: "#9b98b2",
                padding: 8,
                font: {
                  size: 11,
                  weight: "700"
                },
                callback(value) {
                  return {
                    95: "A",
                    85: "B",
                    75: "C",
                    65: "D",
                    55: "F"
                  }[value];
                }
              }
            }
          }
        }
      });
    });
  }

  content.querySelectorAll(".todo-complete-form").forEach((form) => {
    form.addEventListener("submit", () => {
      const row = form.closest(".todo-row");
      const button = form.querySelector(".todo-checkbox");

      row.classList.add("is-completing");
      button.disabled = true;
      button.setAttribute("aria-label", "Marking to-do complete");
    });
  });

  content.querySelectorAll(".grade-review-form").forEach((form) => {
    form.addEventListener("submit", (event) => {
      const button = form.querySelector("button");
      if (button.disabled) {
        event.preventDefault();
        return;
      }
      button.disabled = true;
      button.textContent = "Saving...";
    });
  });

  content.querySelectorAll(".grade-card").forEach((card) => {
    const rows = Array.from(
      card.querySelectorAll(".grade-list > .grade-row")
    );
    const button = card.querySelector(".grade-more-button");

    if (!button || rows.length <= 5) return;

    let visibleCount = visibleGradeCounts.get(card.id) ?? 5;
    rows.slice(visibleCount).forEach((row) => {
      row.hidden = true;
    });
    button.hidden = visibleCount >= rows.length;

    button.addEventListener("click", () => {
      const nextCount = Math.min(visibleCount + 5, rows.length);

      rows.slice(visibleCount, nextCount).forEach((row) => {
        row.hidden = false;
      });

      visibleCount = nextCount;
        visibleGradeCounts.set(card.id, visibleCount);
      button.hidden = visibleCount >= rows.length;
    });
  });
}

function startDashboardRefresh(content) {
  const refreshInterval = 5 * 60 * 1000;
  const retryInterval = 5 * 1000;
  const visibleGradeCounts = new Map();
  let renderedHTML = content.innerHTML;
  let draftValues = new Map();
  let submitting = false;
  let manualRefreshRunning = false;
  let refreshMessage = "";
  let refreshTimer;
  let refreshing = false;

  const formValues = (form) => JSON.stringify(Array.from(new FormData(form)));

  function initializeContent() {
    draftValues = new Map(
      Array.from(content.querySelectorAll(".todo-edit form, .todo-create form"),
        (form) => [form, formValues(form)])
    );
    initializeDashboard(content, visibleGradeCounts);
    renderManualRefresh();
  }

  function renderManualRefresh() {
    const button = content.querySelector(".refresh-button");
    const status = content.querySelector(".refresh-status");
    if (!button || !status) return;

    button.disabled = manualRefreshRunning;
    button.classList.toggle("is-refreshing", manualRefreshRunning);
    button.setAttribute("aria-label", manualRefreshRunning ? "Refreshing Canvas" : "Refresh Canvas");
    status.textContent = refreshMessage;
  }

  async function requestManualRefresh(form) {
    if (manualRefreshRunning) return;
    manualRefreshRunning = true;
    refreshMessage = "Refreshing Canvas in the background…";
    renderManualRefresh();

    const options = { headers: { Accept: "application/json" }, cache: "no-store" };
    try {
      let response = await fetch(form.action, { ...options, method: "POST" });
      if (!response.ok) throw new Error("Could not start the refresh");
      let { status } = await response.json();
      while (status === "running") {
        await new Promise((resolve) => window.setTimeout(resolve, 2000));
        response = await fetch(form.action, options);
        if (!response.ok) throw new Error("Could not check the refresh");
        ({ status } = await response.json());
      }
      if (status === "idle") throw new Error("The refresh status was lost");
      refreshMessage = status === "succeeded"
        ? "Canvas refresh complete."
        : "Canvas refresh failed. Showing saved data.";
      scheduleRefresh(0);
    } catch (error) {
      refreshMessage = "Could not confirm the Canvas refresh. Please try again.";
    } finally {
      manualRefreshRunning = false;
      renderManualRefresh();
    }
  }

  function scheduleRefresh(delay) {
    window.clearTimeout(refreshTimer);
    refreshTimer = window.setTimeout(refresh, delay);
  }

  function refreshBlocked() {
    const focused = document.activeElement;
    return submitting ||
      (content.contains(focused) && focused.matches("input, select, textarea, :focus-visible")) ||
      content.querySelector(".todo-edit[open], .todo-create[open]") ||
      Array.from(draftValues).some(([form, values]) => formValues(form) !== values);
  }

  async function refresh() {
    if (refreshing) {
      scheduleRefresh(retryInterval);
      return;
    }

    refreshing = true;
    // A manual refresh can request another read while this one is in progress.
    refreshTimer = undefined;
    let delay = refreshInterval;
    try {
      if (refreshBlocked()) {
        delay = retryInterval;
        return;
      }

      // The dashboard GET renders the server's latest cached Canvas data.
      const response = await fetch(window.location.href, { cache: "no-store" });
      if (!response.ok) return;

      const html = await response.text();
      const page = new DOMParser().parseFromString(html, "text/html");
      const nextContent = page.querySelector("#dashboard-content");
      if (!nextContent || nextContent.innerHTML === renderedHTML) return;

      // An editor may have opened while the request was in flight.
      if (refreshBlocked()) {
        delay = retryInterval;
        return;
      }

      const nextActionsOpen = content.querySelector(".next-actions-more-details")?.open;
      if (window.Chart) {
        content.querySelectorAll("[data-grade-trend-index]").forEach((canvas) => {
          Chart.getChart(canvas)?.destroy();
        });
      }

      renderedHTML = nextContent.innerHTML;
      content.replaceChildren(...nextContent.childNodes);
      if (nextActionsOpen) {
        const nextActions = content.querySelector(".next-actions-more-details");
        if (nextActions) nextActions.open = true;
      }
      initializeContent();
    } catch (error) {
      console.warn("Unable to refresh the EmberGuide dashboard", error);
    } finally {
      refreshing = false;
      if (refreshTimer === undefined) scheduleRefresh(delay);
    }
  }

  content.addEventListener("submit", (event) => {
    if (event.defaultPrevented) return;
    if (event.target.matches(".refresh-form")) {
      event.preventDefault();
      requestManualRefresh(event.target);
    } else {
      submitting = true;
    }
  });
  window.addEventListener("pageshow", (event) => {
    if (event.persisted) submitting = false;
  });

  initializeContent();
  if (!content.hasAttribute("data-refresh-disabled")) {
    scheduleRefresh(refreshInterval);
  }
}

const dashboardContent = document.getElementById("dashboard-content");
if (dashboardContent) startDashboardRefresh(dashboardContent);
