# Task Planner

A .NET MAUI task-planning and time-tracking app targeting Android, iOS, Mac Catalyst, and Windows (Windows target builds require Windows).

> **Project status:** Development project. A public, versioned release has not yet been validated. The Android CI workflow is being stabilized; do not treat this repository as a production-ready app or assume an AAB is available.

## Features present in the codebase

- Dashboard with task totals, completion progress, overdue, due-soon, and priority summaries.
- Create and edit tasks with descriptions, due dates, priorities, status, categories, and tags.
- Subtasks and completion tracking.
- Search tasks by title, description, and tags; filter and sort task lists.
- Estimate and record actual task duration.
- Log time against tasks and review recent entries and summaries.
- Local SQLite persistence.
- Light/dark appearance setting.

The app currently seeds demo tasks into a newly initialized empty database. This is useful for development previews; it should be reviewed before a production release.

## Technology

- .NET 10 / .NET MAUI
- C# and XAML
- CommunityToolkit.Mvvm
- Nalu.Maui and Nalu.Maui.VirtualScroll
- SQLite

## Repository layout

```text
.
├── .github/
│   ├── ISSUE_TEMPLATE/
│   ├── pull_request_template.md
│   └── workflows/main.yml
├── MauiNaluSample-main/
│   ├── MauiNaluSample.slnx
│   └── src/Nalu.Maui.TaskFlow/
│       ├── Nalu.Maui.TaskFlow.csproj
│       ├── Models/
│       ├── Pages/
│       ├── PageModels/
│       ├── Services/
│       ├── Platforms/
│       └── Resources/
├── CONTRIBUTING.md
├── LICENSE
├── SECURITY.md
└── README.md
```

## Development setup

### Prerequisites

1. Install the .NET 10 SDK.
2. Install the .NET MAUI workload for your target platform.
3. For Android, install the Android SDK and required build tools.

### Build for Android

Run from the project directory:

```bash
cd MauiNaluSample-main/src/Nalu.Maui.TaskFlow
dotnet workload install maui-android
dotnet restore
dotnet build Nalu.Maui.TaskFlow.csproj -f net10.0-android
```

A signed release build additionally requires a valid Android signing keystore and credentials. Never commit keystores, private keys, passwords, service-account JSON files, or access tokens.

## GitHub Actions

The workflow at `.github/workflows/main.yml` builds a signed Android App Bundle on relevant pushes to `main`, version tags matching `v*`, or manual workflow dispatch.

Configure these encrypted repository Actions secrets before expecting a signed artifact:

- `KEYSTORE_FILE`: Base64-encoded Android keystore.
- `KEYSTORE_PASSWORD`: Keystore password.
- `KEY_ALIAS`: Signing key alias.
- `KEY_PASSWORD`: Signing key password.

A successful run uploads an artifact named `signed-aab` with 30-day retention. Documentation-only changes do not trigger an Android build.

Firebase App Distribution is separately opt-in: it runs only after a manual dispatch from `main` when the repository Actions variable `ENABLE_FIREBASE_DISTRIBUTION` is `true`, and requires `FIREBASE_SERVICE_ACCOUNT` and `FIREBASE_APP_ID` secrets. Google Play publishing is not configured.

## Release-readiness notes

Before creating a public release, the maintainer must resolve and verify the app's store identity. The current project file declares Android application ID `com.taskplannerdanilla.app`, while some in-app settings/about content still identifies the app as “Time Tracker” / “Danila Gifts” and the repository contains a public certificate naming another individual. Confirm the rights to use these names and certificate, and update the application ID, branding, signing identity, and privacy disclosures as appropriate before distributing builds. Do not publish using an identity you do not control.

The repository currently has no verified product screenshots. Add genuine screenshots captured from a working build before presenting the project as a finished app.

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Use the issue templates for reproducible bug reports and feature proposals. Never include credentials, private keys, personal data, or generated build output.

## Security

See [SECURITY.md](SECURITY.md) for private vulnerability reporting instructions.

## License

A repository-level [MIT License](LICENSE) is present. Before redistributing this project, confirm that you own or have permission to relicense all source code, branding, certificates, and bundled assets. Third-party libraries and assets remain subject to their own licenses and notices.

## Maintainer

Repository maintained by [@pant-pankaj](https://github.com/pant-pankaj).
