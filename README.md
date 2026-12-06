# Smart Crash & Traffic Management System

A web-based project focused on road safety, traffic monitoring, accident reporting, and traffic-data visualisation.

[Live Demo](https://smart-traffic-senp.vercel.app/) · [GitHub Repository](https://github.com/athulkkoshy/smart-traffic-system)

---

## Project Overview

The Smart Crash & Traffic Management System is intended to give users a central place to explore traffic conditions, view map-based information, and report road incidents. The repository includes a JavaScript traffic-management controller, a Vite project configuration, Progressive Web App files, supporting assets, and a standalone Google Maps test page.

> **Repository status:** The current GitHub snapshot is incomplete. The React entry file referenced by `index.html` (`src/main.jsx`) and the backend folder referenced by the launcher are not present. See [Known Setup Gaps](#known-setup-gaps) before attempting to run the full application.

---

## Key Features

The project is designed around these areas:

- **Traffic Monitoring:** Display traffic information for road corridors.
- **Interactive Maps:** Map-based visualisation of traffic and incident locations.
- **Accident Reporting:** Interface for entering road-incident details.
- **Dashboard Analytics:** Visual presentation of traffic and accident information.
- **Incident Tracking:** Organisation of reported incidents.
- **Responsive Interface:** User-friendly layout across screen sizes.
- **Progressive Web App Support:** Web app manifest and service worker files.

The exact availability of each feature depends on restoring the missing application source files.

---

## Technology Stack

| Area | Technology | Repository evidence |
|---|---|---|
| Frontend framework | React 18 | Declared in `package.json` |
| Development/build | Vite 5 | `vite.config.js`, `package.json` |
| Styling | Tailwind CSS 3, PostCSS | Configuration files in the root |
| Maps | Leaflet | Declared dependency and map code in `app.js` |
| Charts | Chart.js | Declared dependency |
| PWA | Web App Manifest, Service Worker | `public/manifest.json`, `public/sw.js` |
| Backend/database | Not included in this snapshot | The launcher expects a backend, but its source files are absent |

---

## Repository Structure

Build configuration remains in the repository root because Vite and the package manager expect it there. Supporting files are grouped by purpose.

```text
smart-traffic-system/
│
├── public/
│   ├── assets/
│   │   ├── sidebar-bg.jpg
│   │   └── sidebar-bg.png
│   ├── manifest.json
│   └── sw.js
│
├── scripts/
│   ├── start_app.bat
│   └── start_mysql.ps1
│
├── tests/
│   └── google_maps_test.html
│
├── app.js
├── index.html
├── package.json
├── package-lock.json
├── vite.config.js
├── tailwind.config.js
├── postcss.config.js
├── .gitignore
└── README.md
```

The two sidebar image files are retained under their original extensions; they currently contain identical file data.

---

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/athulkkoshy/smart-traffic-system.git
cd smart-traffic-system
```

### 2. Install frontend dependencies

```bash
npm ci
```

### 3. Start the Vite development server

```bash
npm run dev
```

Vite will display the local development URL in the terminal. The complete React application will only render after the missing frontend source is restored.

### 4. Optional: Start MySQL on Windows

Open PowerShell as Administrator from the repository root and run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\start_mysql.ps1
```

### 5. Windows launcher

Run `scripts/start_app.bat`. It checks for the expected frontend and backend entry files and reports when they are missing rather than trying to launch unavailable components.

---

## Known Setup Gaps

The following files or folders are referenced by the project configuration but are not present in the current repository snapshot:

- `src/main.jsx` — referenced by `index.html` as the Vite/React entry point.
- `backend/app.py` — expected by the Windows launcher.
- `icons/icon-192.svg` and `icons/icon-512.svg` — referenced by the PWA manifest.

The repository also does not currently include a backend requirements file or database schema. These components need to be restored or added before the complete full-stack application and PWA installation flow can be verified.

---

## How the System Is Intended to Work

1. A user opens the traffic-management application.
2. Traffic information is explored through the interface and map.
3. A user submits road-incident details through the reporting flow.
4. A backend processes and stores incident information.
5. Administrators review incident reports.
6. Traffic information and statistics are presented through maps and dashboards.

This describes the intended workflow; it is not a claim that every step is currently runnable from the files in this repository.

---

## Future Enhancements

- Real-time traffic data integration.
- AI-based accident-risk prediction.
- Traffic congestion analysis.
- Emergency notification support.
- Accident hotspot identification.
- More detailed analytics and reporting.
- Improved mobile experience.

---

## Developer

**Athul K Koshy**  
BCA Student | Artificial Intelligence & Machine Learning

- **GitHub:** [@athulkkoshy](https://github.com/athulkkoshy)
- **LinkedIn:** [Connect with me](https://www.linkedin.com/in/athul-k-koshy-340bb8325/)
- **Portfolio:** [Visit my portfolio](https://athulkkoshy1.netlify.app/)

---

*Developed as a project focused on smart traffic management and road safety.*
