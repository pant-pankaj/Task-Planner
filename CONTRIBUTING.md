# Contributing

Thank you for considering a contribution to Task Planner.

## Before you start

- Check existing issues and pull requests to avoid duplicating work.
- For a substantial change, open an issue first to discuss the proposed approach.
- Keep changes focused and consistent with the existing .NET MAUI and C# structure.

## Development setup

1. Install the .NET 10 SDK.
2. Install the .NET MAUI workload for your target platform.
3. Open `MauiNaluSample-main/MauiNaluSample.slnx` in a compatible IDE, or work directly with the project at `MauiNaluSample-main/src/Nalu.Maui.TaskFlow`.
4. Restore dependencies with `dotnet restore`.
5. Build for Android with `dotnet build Nalu.Maui.TaskFlow.csproj -f net10.0-android` from the project directory.

## Pull requests

Please include:

- A clear description of the problem and the proposed change.
- Steps to test the change and the platforms tested.
- Screenshots or recordings for visible UI changes, when applicable.
- Any relevant issue references.

Keep pull requests reasonably small and avoid unrelated formatting or generated-file changes.

## Security and secrets

Never commit signing keystores, private keys, passwords, API tokens, service-account files, or other credentials. Report suspected vulnerabilities privately to the repository maintainer rather than publishing exploit details in an issue.

## License

By submitting a contribution, you agree that your contribution will be made available under the repository's MIT License, subject to applicable law.
