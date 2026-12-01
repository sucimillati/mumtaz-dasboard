# Mumtaz Teacher Dashboard (Free starter)

A self-contained browser prototype with local storage for attendance, child reports, lesson plans, tuition cycle tracking, student management, and JSON backup/CSV export.

## Open
Open `index.html` in a modern browser. It is designed for mobile and desktop.

## Rules configured
- 10-session cycle = Rp625,000.
- Attendance statuses: Hadir and Alpa count; Izin and Sakit do not count.
- A school-cancelled session is not entered/saved.
- When admin confirms payment, the cycle resets to zero and payment history remains.

## Important limitations
This is a local prototype. Data stays in the browser/device and is not shared among teachers, not cloud-synced, and does not have authentication or secure child data access. Export backups regularly; use sample data until a secure database and login are implemented.

## Free publishing option
This static prototype can be published free using GitHub Pages (upload `index.html` to a repository and enable Pages), but a public URL is not a secure shared-data system. For real student records, next step is to add Supabase authentication, database, storage and Row Level Security before deployment.
