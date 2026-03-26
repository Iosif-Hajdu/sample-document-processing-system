# Next Steps

## Issues resolved
- Transformed DocumentProcessor.Web.csproj to net8.0

## Summary

The transformation appears to have completed successfully. No build errors were detected across any of the projects in the solution, including the most independent project `DocumentProcessor.Web`.

## Validation Steps

### 1. Restore Dependencies

Run the following command from the solution root to ensure all NuGet packages are restored correctly:

```bash
dotnet restore
```

Review the output for any warnings related to package compatibility or missing packages.

### 2. Build the Solution

Perform a full solution build to confirm there are no errors:

```bash
dotnet build --configuration Release
```

Address any warnings that appear, particularly those related to nullable reference types, deprecated APIs, or target framework compatibility.

### 3. Run Unit Tests

If the solution contains test projects, execute them to verify that existing functionality has not been broken during the transformation:

```bash
dotnet test --configuration Release --logger "console;verbosity=detailed"
```

Review any failing tests and determine whether they are caused by the migration or were pre-existing issues.

### 4. Review Target Framework

Open `DocumentProcessor.Web.csproj` and confirm the `<TargetFramework>` element is set to the intended version, for example:

```xml
<TargetFramework>net8.0</TargetFramework>
```

Ensure all dependent projects in the solution target a compatible framework version.

### 5. Check for Removed or Changed APIs

Cross-platform .NET removes or changes certain APIs that were available in .NET Framework. Use the .NET Upgrade Assistant compatibility analyzer or review the Microsoft migration documentation to check for:

- `System.Web` usages that may have been replaced with ASP.NET Core equivalents
- Windows-specific APIs that may not be available on Linux or macOS
- Configuration system changes (e.g., `Web.config` to `appsettings.json`)

Run the following command if the .NET Upgrade Assistant is installed:

```bash
upgrade-assistant analyze
```

### 6. Run the Application Locally

Start the application and verify it runs as expected:

```bash
dotnet run --project src/DocumentProcessor.Web/DocumentProcessor.Web.csproj --configuration Release
```

Navigate to the application in a browser and exercise the primary workflows to confirm runtime behavior is correct.

### 7. Verify Static Files and Configuration

Confirm that static files, connection strings, and application settings have been correctly migrated from `Web.config` to `appsettings.json` or environment variables. Check that middleware configuration in `Program.cs` or `Startup.cs` correctly handles routing, authentication, and any other previously configured HTTP modules or handlers.

### 8. Cross-Platform Smoke Test

If cross-platform support is a goal, run the application on a non-Windows environment (Linux or macOS) to identify any remaining platform-specific dependencies that may not surface during a Windows build.