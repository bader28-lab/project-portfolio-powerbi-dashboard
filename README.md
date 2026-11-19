# 📊 Project Portfolio Dashboard in Power BI

**Which projects are drifting on cost, time or deliverables, and who needs to know?** A Power BI report for a medical devices company (case study) that follows 104 IT and Marketing projects in 52 countries. One report serves three levels of directors, and row level security shows each of them only their own scope.

![Portfolio view](images/02_portfolio_view.png)

Project 7 of the OpenClassrooms Data Analyst program · Built entirely in Power BI Service, from a Mac · The report is in French.

## 📋 Business context

The Project Management Office tracks its projects in spreadsheets and cannot see where they drift. It asked for a dashboard with:

- **Three indicators**: cost, duration and deliverables, each compared with the plan.
- **An alert rule**: a gap above 15% between plan and actual, on any indicator, puts the project in alert.
- **Three audiences**: the General Director decides whether to stop or continue projects, Regional Directors step in when a region drifts, Country Directors take corrective action on their own projects.
- **A world map** showing where projects are most at risk, and a way to refresh the report when new data arrives.

## 🎯 Key results

Figures from the case study data, as shown in the report.

- **The portfolio is 10.6% over budget**: 62.0 M€ spent against 56.1 M€ planned, an overrun of 5.9 M€.
- **Marketing carries the overrun**: product launches run 12.0% over budget, CRM projects 4.5% under. Marketing is 91% of the planned budget.
- **The last phase costs the most**: Manufacturing alone accounts for 3.5 M€ of the 5.9 M€ overrun.
- **76 projects out of 104 are in alert**, but not all for bad reasons. Of the 48 planning alerts, 40 are projects finishing earlier than planned, and 16 of the 53 budget alerts are underspends. The rule follows the brief (a 15% difference either way); a director would also want to tell late from early.
- **Asia Pacific is the only region under budget** (92% of planned cost). Central and Eastern Europe, Middle East and Africa has the most projects (56), 40 of them in alert, and 3.4 M€ of the overrun.

## 📁 Data

Seven sheets in one Excel file provided with the case study: planned values per project and phase, actual cost, duration and deliverables per project and phase, project type, project location, and the region of each country.

| Table | Grain | Rows |
|---|---|---|
| `Projects_plans` | Project and phase | 520 |
| `Actual_Costs`, `Actual_Duration`, `Actual_Delivrable` | Project and phase | 520 each |
| `Project type` | Project | 104 |
| `Projects_Locations` | Project | 104 |
| `Country_Profiles` | Country | 52 |

The file is in [`data/sanitoral_projects.xlsx`](data/sanitoral_projects.xlsx), with its [data dictionary](data/data_dictionary.xlsx). Marketing projects have four phases (1 to 4), IT projects six (A to F), with planned and actual figures for each.

## 🔬 Approach

![Data model](images/data_model.png)

| Decision | Why |
|---|---|
| Composite key `Project_Phase` built in Power Query | Plan and actuals share two columns, project and phase. A key on project alone would create a many to many relationship; the composite key gives a clean one to one join between the plan and each actual table |
| Plan table at the center, dimensions around it | Project type, location and country filter the plan, and the plan filters the actuals. One filter path, no ambiguity |
| Alert counted project by project | `FILTER(VALUES(Project ID), ...)` computes the variance of each project before comparing it to 15%. Comparing the portfolio total to 15% would hide drifting projects behind the others |
| Alert status as a calculated column | Turns a measure into a fixed status per project, so it can drive slicers and the map legend |
| Row level security with two roles | `Directeur Regional` sees one region, `Directeur Pays` one country, the General Director sees everything. The same pages serve all three |
| Titles computed in DAX | The budget card title and the Gantt title follow the filters, so a refresh with new data never leaves a wrong number in a title |
| Source read from a web URL | Power BI Service on a Mac has no local file access and refreshing from OneDrive needed a business licence. Reading the file from a web address made the refresh work from the Service alone |
| What if threshold on the budget gap | A slider on the Focus Financier page keeps only projects above a chosen overrun |

All the DAX used by the report is in [`dax/measures.dax`](dax/measures.dax), and the seven Power Query queries are in [`power_query/`](power_query/).

## 🖼️ Report pages

| Page | For | Content |
|---|---|---|
| Accueil | Everyone | Purpose of the report, navigation |
| Vue Portefeuille | General Director | Overrun, three alert gauges, map of projects at risk, project table |
| Vue Régionale | Regional Directors | Budget by region, alerts by region, cost against time drift, budget consumption |
| Vue Pays | Country Directors | Top countries by cost, alerts by country, cost against time drift by country |
| Focus Financier | Finance | Budget consumption, overrun by type, region and phase, cost variance over time |
| Gantt | Project follow up | Planned phases of the selected project |
| Mise à jour & modèle | Maintenance | Refresh procedure, Power Query steps, data model |

<details>
<summary>Other pages</summary>

![Home](images/01_home.png)
![Regional view](images/03_regional_view.png)
![Country view](images/04_country_view.png)
![Financial focus](images/05_financial_focus.png)
![Gantt](images/06_gantt.png)
![Update procedure and model](images/07_update_and_model.png)

</details>

## 🎓 Skills

- Frame a dashboard from a client brief: audiences, indicators, alert rule
- Model data around the right grain, with a composite key and one to one relationships
- Write DAX that iterates at project level, and calculated columns where a fixed status is needed
- Secure a report with row level security, one report for three audiences
- Build and maintain a report entirely in Power BI Service, including Power Query Online
- Document a refresh procedure that someone else can follow

## 🛠️ Tech stack

| Tool | Use |
|---|---|
| Power BI Service | Report, semantic model editing, row level security |
| Power Query Online (M) | Cleaning and the composite key |
| DAX | Measures, alert rule, dynamic titles |
| Azure Maps visual | World map of projects |
| Gantt visual (MAQ Software) | Project planning |

## 🗂️ Repository structure

```
├── project_portfolio_dashboard.pbix   The report, ready to open in Power BI Desktop
├── data/
│   ├── sanitoral_projects.xlsx   Case study data, seven sheets
│   └── data_dictionary.xlsx
├── dax/
│   └── measures.dax          Every measure the report uses, grouped by purpose
├── power_query/              The seven queries, one file each
├── images/                   Captures of the report pages and the model
└── README.md
```

## ▶️ How to reproduce

Open `project_portfolio_dashboard.pbix` in Power BI Desktop, or upload it to Power BI Service: the data is already loaded. To refresh it or rebuild the model from scratch:

1. In Power BI, create a blank query for each file in `power_query/` and paste its code.
2. Replace the URL in `Source` with the raw address of `data/sanitoral_projects.xlsx` in this repository, or with a local path (it pointed to a repository that no longer exists).
3. Create the relationships shown in the data model, then the measures from `dax/measures.dax`.
4. Add the two roles in Manage roles: `[Region] = "Western Europe"` and `[Country] = "France"` on `Country_Profiles`.

## ⚠️ Limitations

- **Early and late projects share the same alert**: the absolute value follows the brief, but 40 of the 48 planning alerts are early finishes. A signed rule, or two statuses (overrun and underrun), would make the alerts actionable.
- **Static row level security**: each role is tied to one region or one country, which is enough to show the mechanism. In production, a mapping table between users and scopes with `USERPRINCIPALNAME()` would give each director their own view without one role per person.
- **Home page figures are typed in**: 104 projects, 2018 to 2022 and 4 regions are written in the HTML measure. They should be computed like the rest of the report.
- **The budget card always says "Dépassement"**, even when the gap is negative.
- **The Gantt shows planned dates only**, and in the data the phases of a project often overlap, although the brief describes them as successive.
- **The map locates countries by their French name**, without an ISO code, so placement depends on how the map service reads each name.

## 🔒 Privacy

The data is fictional case study data. The framing document is not published.

## 👤 Author

**Bader B.**, Data Analyst in training at OpenClassrooms
