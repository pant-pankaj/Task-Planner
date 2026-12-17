# Task Planner

A cross-platform task-planning and time-tracking application built with **.NET MAUI**.

The application project is currently located at `MauiNaluSample-main/src/Nalu.Maui.TaskFlow`.

## Technology

- .NET 10 and .NET MAUI
- C#
- XAML
- CommunityToolkit.Mvvm
- Nalu.Maui
- SQLite-related packages

## Supported targets

The project file declares Android, iOS, Mac Catalyst, and Windows targets. Actual build availability depends on the operating system and the corresponding .NET MAUI workloads.

## Repository layout

```text
.
├── .github/workflows/          # Android build and optional distribution
├── MauiNaluSample-main/
│   ├── MauiNaluSample.slnx
│   └── src/Nalu.Maui.TaskFlow/
│       ├── Nalu.Maui.TaskFlow.csproj
│       ├── App.xaml
│       ├── AppShell.xaml
│       ├── Models/
│       ├── Pages/
│       ├── PageModels/
│       ├── Services/
│       └── Resources/
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Getting started

### Prerequisites

1. Install the .NET 10 SDK.
2. Install the .NET MAUI workload for the platform you want to build.
3. For Android, install the Android SDK and required build tools.

### Build for Android

Run these commands from the project directory:

```bash
cd MauiNaluSample-main/src/Nalu.Maui.TaskFlow
dotnet workload install maui-android
dotnet restore
dotnet build Nalu.Maui.TaskFlow.csproj -f net10.0-android
```

Creating a signed release requires your own Android signing keystore and credentials. Never commit keystores, passwords, service-account JSON files, access tokens, or other secrets.

## Continuous integration

The GitHub Actions workflow at `.github/workflows/main.yml` builds a signed Android App Bundle when code is pushed to `main`, when a `v*` version tag is pushed, or when the workflow is manually started.

The workflow requires these encrypted repository Actions secrets:

- `KEYSTORE_FILE`: Base64-encoded Android keystore.
- `KEYSTORE_PASSWORD`: Keystore password.
- `KEY_ALIAS`: Signing key alias.
- `KEY_PASSWORD`: Signing key password.

A successful build uploads an artifact named `signed-aab` for 30 days. A version tag such as `v1.0.0` also runs the same build, making it possible to validate a release candidate before publishing it.

Firebase App Distribution is separately gated and will run only on a manual workflow dispatch from `main` when the repository Actions variable `ENABLE_FIREBASE_DISTRIBUTION` is set to `true`. It additionally requires `FIREBASE_SERVICE_ACCOUNT` and `FIREBASE_APP_ID` secrets. Normal pushes and tags do not distribute builds to external services.

Google Play publishing is not currently configured in this workflow. Do not assume a successful CI build has been uploaded to Google Play.

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

- Report reproducible bugs with steps, expected behavior, and actual behavior.
- Keep pull requests focused and explain why the change is needed.
- Include screenshots or recordings for user-interface changes where useful.
- Do not include private keys, signing files, credentials, personal data, or generated build output.

## License

The original project code in this repository is made available under the [MIT License](LICENSE).

Third-party libraries, tools, assets, and other externally sourced materials remain subject to their own licenses and notices. The MIT license for this repository does not replace those terms.

## Maintainer

Maintained by [@pant-pankaj](https://github.com/pant-pankaj).
