Git Budget allows you to track your spendings and see if you're in the budget

## Components

| Component | Android | iOS | Linux | macOS | Windows | Description | Image |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [cui](components/cui) | — | ✓ | ? | ✓ | ✓ | Common UI controls and modifiers for SwiftUI and SwiftCrossUI. | — |
| [diabri](components/diabri) | — | — | — | ✓ | — | C Dialect runtime with context, controller, and callback registration. | — |
| [git](components/git) | — | Scaffold | — | ✓ | Scaffold | Swift Dialect component that prepares the checkout directory, forwards settings to the C bridge, and reports clone results. | — |
| [gitbri](components/gitbri) | — | — | — | ✓ | — | C bridge that initializes libgit2 and clones repositories. | — |
| [hgc](components/hgc) | — | Scaffold | — | ✓ | Scaffold | Hello Git Clone sample UI with repository settings and a Sync action. | — |
| [hp](components/hp) | ? | ✓ | ? | ✓ | ✓ | Hello Platform sample UI for validating platform support. | ![Hello Platform on iOS](docs/img/hello-platform_ios.jpg) |
| [other](components/other) | ? | ✓ | ? | ✓ | ✓ | Shared Swift and C utilities, including logging and string helpers. | — |
| [umbri](components/umbri) | — | — | — | ✓ | — | Swift-importable umbrella C module that combines `diabri` and `gitbri` and links libgit2. | — |

✓ indicates current platform integration, — indicates no target wiring, and ? indicates unverified coverage. The iOS and Windows Git Clone scaffolds include the shared Swift sources and still need the C bridge wired in.

## Build prerequisites

Git Budget is a cross-platform application with shared logic in Swift
driven by [Dialect](https://github.com/OGStudio/dialect)

### iOS

* Install Xcode 26+
* Install XcodeGen

    `brew install xcodegen`

### macOS

* Install Xcode 26+

### Windows

![Developer mode][w11-dev-mode]

* Install Windows 11
    
    Use x64 Windows if you want to target both Intel and ARM

* Install [Visual Studio 2022 and Swift toolchain][vs]
* Install App Runtime

    `winget install --id Microsoft.WindowsAppRuntime.1.5 -e --source winget`

* Enable developer mode

    Settings -> System -> Advanced -> Developer Mode: On (see the screenshot above)

* Install Git Bash

    `winget install --id Git.Git -e --source winget`

    While in Git Bash installation wizard, select defaults

* Inside Git Bash: configure Git to use actual symlinks

    `git config --global core.symlinks true`

* Inside GitBash: find the location of `swift.exe`

    ```
    $ find /c -name swift.exe 2>/dev/null
    /c/Users/mk/AppData/Local/Programs/Swift/Toolchains/6.4.2+Asserts/usr/bin/swift.exe
    ```

* Inside Git Bash: to `~/.bash_profile` add Swift location (without `swift.exe`) to `PATH`

    `export PATH="$PATH:/c/Users/mk/AppData/Local/Programs/Swift/Toolchains/6.4.2+Asserts/usr/bin"`

* Restart Git Bash

* Make sure Swift compiler is working

    ```
    $ swift --version
    Swift version 6.4.2 (swift-6.4.2-RELEASE)
    Target: x86_64-unknown-windows-msvc
    Build config: +assertions
    ```

[vs]: https://www.swift.org/install/windows/
[w11-dev-mode]: docs/img/w11-dev-mode.jpg
