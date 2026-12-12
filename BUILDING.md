# git clone

<!-- continuum-current-status:begin -->
> Project checkpoint — 2026-10-24: lickx, Mobius and the selected WhiteCore
> ports/native workflow adapters are implemented in source. The former 11 blocked
> WebUI routes now have native workflows. Live/provider acceptance remains open.
> See the [current donor audit](doc/whitecore-continuum-improvement-audit.md),
> [WebUI backlog](doc/parity-webui.md) and [test handoff](doc/donor-feature-test-handoff.md).
> Earlier dated checkpoints below retain their historical scope; they do not
> supersede this status or certify deployment.
<!-- continuum-current-status:end -->

get or update source from git

 `git clone git://opensimulator.org/git/opensim`
	


# Building on Windows

## Requirements
  To building under Windows, the following is required:

  * [dotnet 10.0 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/10.0)

optionally also

  * [Visual Studio .NET](https://visualstudio.microsoft.com/vs/features/net-development/), version 2022 or later
  

### Building
 To create the project files, run   

  `runprebuild.bat`

run 
  `compile.bat`

Or load the generated OpenSim.sln into Visual Studio and build the solution.

Configure, see below

Now just run `OpenSim.exe` from the `bin` folder, and set up the region.

# Building on Linux / Mac

## Requirements

 * [dotnet 10.0 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/10.0)
 * libgdiplus 
 
 if you have mono 6.x complete, you already have libgdiplus, otherwise you need to install it
 using a package manager for your operating system, like apt, brew, macports, etc
 for example on debian:
 
 `apt-get update && apt-get install -y apt-utils libgdiplus libc6-dev`

### Building
  To create the project files, run:

  `./runprebuild.sh`

  then run

 `dotnet build --configuration Release OpenSim.sln`
  

Configure. See below

run `./opensim.sh` from the `bin` folder, and set up the region



# Configure #
## Standalone mode ##
Copy `OpenSim.ini.example` to `OpenSim.ini` in the `bin/` directory, and verify the `[Const]` section, correcting for your case.

On `[Architecture]` section uncomment only the line with Standalone.ini if you do now want HG, or the line with StandaloneHypergrid.ini if you do

copy the `StandaloneCommon.ini.example` to `StandaloneCommon.ini` in the `bin/config-include` directory.

The StandaloneCommon.ini file describes the database and backend services that OpenSim will use, and is set to use sqlite by default, which requires no setup.


## Grid mode ##
Each grid may have its own requirements, so FOLLOW your Grid instructions!
in general:
Copy `OpenSim.ini.example` to `OpenSim.ini` in the `bin/` directory, and verify the `[Const]` section, correcting for your case
 
On `[Architecture]` section uncomment only the line with Grid.ini if you do now want HG, or the line with GridHypergrid.ini if you do

and copy the `GridCommon.ini.example` file to `GridCommon.ini` inside the `bin/config-include` directory and edit as necessary



# References

* http://opensimulator.org/wiki/Build_Instructions
* http://opensimulator.org/wiki/Configuration

## Continuum .NET 10 baseline

Continuum's maintained applications, addons, migration tool and regression
projects target net10.0. Install the .NET 10 SDK for builds and the .NET 10
runtime on deployment hosts. global.json selects a stable .NET 10 SDK and permits
newer .NET 10 feature bands; a newer major SDK is not selected implicitly.

The standard runprebuild.bat and runprebuild.sh commands now generate .NET 10
projects using the VS 2026 target. The runprebuildnet10 aliases do the same.
The bundled generator and its rebuild project also target .NET 10; rebuilding
it does not require running the historical .NET 6 bootstrap.

For a manual Windows build, copy bin/System.Drawing.Common.dll.win to
bin/System.Drawing.Common.dll before running the generator, so it can resolve
that assembly while generating project references. The shell build uses the
provided .linux variant. Do not enable BinaryFormatter: current master uses
bounded/typed legacy-data decoders instead.

```powershell
dotnet bin/prebuild.dll /target vs2026 /targetframework net10_0 /excludedir "obj | bin" /file prebuild.xml
dotnet build OpenSim.sln -c Release
```

Rebuilding the generator from source uses Prebuild/src/Prebuild.csproj. Generated
OpenSim/Robust runtime configurations must name Microsoft.NETCore.App 10.0.0;
changing a deployment's old JSON file alone is not the migration. Deploy the
matching built assemblies and native runtimes together after acceptance.
