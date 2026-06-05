# School Parent Portal App (`school_parent_app`)

The **School Parent Portal** is a dedicated mobile application designed for parents to monitor their child's academic progress, track attendance records, submit leave requests, view fee balances, read school announcements, and view real-time school bus GPS tracking coordinates.

## Key Features

- **Academic Progress Tracker**: View homework assignments, scheduled examinations, marks sheets, and feedback directly.
- **Attendance Registry**: Daily and monthly calendars reporting student present/absent status.
- **Administrative Circulars**: Notice board for general and urgent school notifications, including PTA meetings.
- **Leave Request Submissions**: Digital form builder for parents to request student leaves, with automated notifications of approvals or rejections from the admin office.
- **Fee Ledger Transactions**: Log and view receipts of paid tuition fees, transportation charges, material expenses, and other bills.
- **Real-Time GPS Bus Tracking**: Built-in interactive map interfaces powered by OpenStreetMap (`flutter_map`) to track the exact live coordinates of the student's assigned school bus route.
- **Direct Messaging Rooms**: Built-in chat channel connecting parents directly with the classroom teacher.

---

## Tech Stack

- **Framework**: [Flutter](https://flutter.dev) (v3+)
- **Architecture & State Management**: [GetX](https://pub.dev/packages/get)
- **Map & Location**: [Flutter Map](https://pub.dev/packages/flutter_map) & [LatLong2](https://pub.dev/packages/latlong2)
- **Database & Services**: Google [Cloud Firestore](https://pub.dev/packages/cloud_firestore), [Firebase Authentication](https://pub.dev/packages/firebase_auth), and [Firebase Cloud Messaging](https://pub.dev/packages/firebase_messaging).
- **Responsive Layouts**: [Responsive Framework](https://pub.dev/packages/responsive_framework) for optimized smartphone and tablet styling.
- **Shared Package**: Dependency on [`school_core`](https://github.com/kratosvijay/myschoolapp_core.git) for entity models and database helper wrappers.

---

## Setup & Running Locally

### Prerequisites
1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Configure a connected physical device, emulator, or simulator.

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/kratosvijay/myschoolapp_parent_app.git
   cd myschoolapp_parent_app
   ```
2. Retrieve packages (this resolves and downloads the shared `school_core` library dependency from GitHub):
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```
