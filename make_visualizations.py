"""Create polished, GitHub-ready charts for the Irish data jobs README."""
from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np

OUT = Path("assets")
OUT.mkdir(exist_ok=True)
NAVY, BLUE, TEAL = "#132238", "#2F6BFF", "#00A6A6"
BLUE_LIGHT, SLATE, GRID, BG = "#DCE7FF", "#64748B", "#E8EDF4", "#F7F9FC"

plt.rcParams.update({
    "font.family": "DejaVu Sans", "font.size": 11, "text.color": NAVY,
    "axes.labelcolor": SLATE, "xtick.color": SLATE, "ytick.color": NAVY,
    "axes.facecolor": BG, "figure.facecolor": BG,
})

def canvas(title, subtitle, takeaway, figsize=(12, 7)):
    fig, ax = plt.subplots(figsize=figsize)
    fig.subplots_adjust(left=.14, right=.94, top=.76, bottom=.19)
    fig.text(.06, .93, title, fontsize=21, fontweight="bold", color=NAVY)
    fig.text(.06, .875, subtitle, fontsize=11.5, color=SLATE)
    fig.text(.06, .055, takeaway, fontsize=10.5, color=NAVY,
             bbox={"boxstyle": "round,pad=.65", "facecolor": BLUE_LIGHT, "edgecolor": "none"})
    return fig, ax

def clean(ax, axis="x"):
    ax.spines[:].set_visible(False)
    ax.grid(axis=axis, color=GRID, linewidth=1)
    ax.set_axisbelow(True)
    ax.tick_params(length=0, pad=8)

def save(fig, stem):
    for ext in ("png", "svg"):
        fig.savefig(OUT / f"{stem}.{ext}", dpi=220, bbox_inches="tight", facecolor=BG)
    plt.close(fig)

# 1 — Horizontal bars keep all category labels on one line.
categories = ["Dublin (non-remote)", "Rest of Ireland", "Location unspecified", "Remote in Ireland"]
da, de = np.array([63.1, 20.7, 9.5, 6.7]), np.array([61.5, 16.6, 12.3, 9.5])
y, h = np.arange(len(categories)), .30
fig, ax = canvas(
    "Dublin is the centre of the Irish data market",
    "Share of 2023 postings within each role and location category",
    "TAKEAWAY   Dublin leads both paths; Data Engineering has the stronger remote share (9.5% vs 6.7%).")
ax.barh(y-h/2, da, h, color=BLUE, label="Data Analyst")
ax.barh(y+h/2, de, h, color=TEAL, label="Data Engineer")
for values, offset in ((da, -h/2), (de, h/2)):
    for value, yi in zip(values, y):
        ax.text(value + 1, yi + offset, f"{value:.1f}%", va="center", fontsize=10, fontweight="bold")
ax.set_yticks(y, categories); ax.invert_yaxis(); ax.set_xlim(0, 72)
ax.set_xlabel("Share of role postings")
ax.legend(frameon=False, ncol=2, loc="lower right", bbox_to_anchor=(1, 1.02))
clean(ax, "x"); save(fig, "01_opportunity_location")

# 2 — Direct labels remove an unnecessary legend.
months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
da_m = np.array([452, 294, 295, 224, 194, 287, 263, 249, 146, 138, 136, 77])
de_m = np.array([338, 208, 216, 181, 157, 189, 145, 115, 122, 106, 77, 69])
fig, ax = canvas(
    "Hiring activity was strongest early in 2023",
    "Monthly Irish job postings in the dataset",
    "TAKEAWAY   January recorded 790 combined postings; but this as a one-year pattern, not a permanent forecast.")
ax.plot(months, da_m, color=BLUE, linewidth=3, marker="o", markersize=5)
ax.plot(months, de_m, color=TEAL, linewidth=3, marker="o", markersize=5)
ax.fill_between(months, da_m, color=BLUE, alpha=.06)
ax.text(11.15, da_m[-1]+10, "Data Analyst", color=BLUE, va="center", fontweight="bold")
ax.text(11.15, de_m[-1]-16, "Data Engineer", color=TEAL, va="center", fontweight="bold")
ax.annotate("452", (0, da_m[0]), xytext=(0, 14), textcoords="offset points", ha="center", fontweight="bold", color=BLUE)
ax.annotate("338", (0, de_m[0]), xytext=(0, -22), textcoords="offset points", ha="center", fontweight="bold", color=TEAL)
ax.set_ylim(0, 500); ax.set_xlim(0, 12.5); ax.set_ylabel("Postings")
clean(ax, "y"); save(fig, "02_hiring_seasonality")

# 3 — Paired horizontal bars make the role contrast explicit.
skills = ["SQL", "Python", "AWS", "Excel", "Azure", "Tableau", "Power BI", "Spark", "Java", "Snowflake"]
da_s = np.array([44.4, 24.9, 4.5, 33.2, 8.3, 24.9, 21.3, 1.8, 1.5, 2.6])
de_s = np.array([53.4, 49.7, 36.2, 4.6, 29.5, 10.9, 11.4, 20.6, 17.4, 15.0])
y, h = np.arange(len(skills)), .34
fig, ax = canvas(
    "One foundation, two different skill profiles",
    "Share of Irish postings mentioning each skill",
    "TAKEAWAY   Build SQL + Python dominate; then  BI tools for analysis or cloud/platform tools for engineering.",
    figsize=(12, 8))
ax.barh(y-h/2, da_s, h, color=BLUE, label="Data Analyst")
ax.barh(y+h/2, de_s, h, color=TEAL, label="Data Engineer")
for values, offset in ((da_s, -h/2), (de_s, h/2)):
    for value, yi in zip(values, y):
        if value >= 8:
            ax.text(value + .8, yi + offset, f"{value:.1f}%", va="center", fontsize=8.5, fontweight="bold")
ax.set_yticks(y, skills); ax.invert_yaxis(); ax.set_xlim(0, 60)
ax.set_xlabel("Share of postings")
ax.legend(frameon=False, ncol=2, loc="lower right", bbox_to_anchor=(1, 1.02))
clean(ax, "x"); save(fig, "03_skill_matrix")

# 4 — Stacked bars show both role mix and total source reach.
sources = ["BeBee Ireland", "LinkedIn", "Trabajo.org", "Indeed", "IrishJobs.ie", "Recruit.net"]
da_j, de_j = np.array([769, 622, 455, 218, 139, 91]), np.array([516, 518, 315, 116, 73, 59])
totals, y = da_j + de_j, np.arange(len(sources))
fig, ax = canvas(
    "Start with the channels that offer the widest reach",
    "Non-senior Irish Data Analyst and Data Engineer postings by source",
    "TAKEAWAY   BeBee and LinkedIn had the largest pools; verify duplicates and apply on employer sites where possible.")
ax.barh(y, da_j, color=BLUE, label="Data Analyst")
ax.barh(y, de_j, left=da_j, color=TEAL, label="Data Engineer")
for total, yi in zip(totals, y):
    ax.text(total + 20, yi, f"{total:,}", va="center", fontweight="bold")
ax.set_yticks(y, sources); ax.invert_yaxis(); ax.set_xlim(0, 1400)
ax.set_xlabel("Potential target postings")
ax.legend(frameon=False, ncol=2, loc="lower right", bbox_to_anchor=(1, 1.02))
clean(ax, "x"); save(fig, "04_job_sources")
