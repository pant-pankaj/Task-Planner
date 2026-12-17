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

The project file currently declares these targets:

- Android
- iOS
- Mac Catalyst
- Windows (Windows 10 SDK 10.0.19041.0 or later)

Actual build availability depends on the operating system and the corresponding .NET MAUI workloads.

## Repository layout

```text
.
├── .github/
│   └── workflows/             # GitHub Actions build and distribution workflow
├── MauiNaluSample-main/
│   ├── MauiNaluSample.slnx
│   └── src/
│       └── Nalu.Maui.TaskFlow/
│           ├── Nalu.Maui.TaskFlow.csproj
│           ├── App.xaml
│           ├── AppShell.xaml
│           ├── Models/
│           ├── Pages/
│           ├── PageModels/
│           ├── Services/
│           └── Resources/
└── README.md
```

## Getting started

### Prerequisites

1. Install the .NET 10 SDK.
2. Install the .NET MAUI workload for the platform you want to build.
3. For Android, install the Android SDK and required build tools (Visual Studio with the .NET MAUI workload is one supported setup).

### Restore and build for Android

Run these commands from the project directory:

```bash
cd MauiNaluSample-main/src/Nalu.Maui.TaskFlow
dotnet workload install maui-android
dotnet restore
dotnet build Nalu.Maui.TaskFlow.csproj -f net10.0-android
```

For other platforms, install the matching MAUI workload and build using the corresponding target framework declared in the project file.

> **Signing note:** Creating a signed release requires your own Android signing keystore and credentials. Never commit keystores, passwords, service-account JSON files, access tokens, or other secrets to this repository. Configure deployment credentials as encrypted GitHub Actions secrets.

## Continuous integration and distribution

The repository includes a GitHub Actions workflow at `.github/workflows/main.yml`. It is configured to build the Android app and contains distribution steps for Firebase App Distribution and Google Play.

Those distribution steps require correctly configured credentials and external service configuration. Forks and contributors should not expect the deployment workflow to work without the repository owner's secrets and permissions. Review the workflow before enabling or changing release automation.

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
