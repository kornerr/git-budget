Git Budget allows you to track your spendings and see if you're in the budget

## Components

| Component | Android | iOS | Linux | macOS | Windows | Description | Image |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bui | ? | √ | ? | √ | ? | **B**udget **UI** provides reusable UI for this budget app | N/A |
| cui | X | √ | ? | √ | √ | **C**ustom **UI** contains functions to make UI syntax look identical across platforms | N/A |
| diabri | X | ? | ? | √ | ? | **Dia**lect C version **bri**dge | N/A |
| fb | ? | ? | ? | √ | ? | **F**ixed **b**udget contains functions for fixed budget logic | N/A |
| git | ? | ? | ? | √ | ? | **Git** access | N/A |
| gitbri | X | ? | ? | √ | ? | **Git bri**dge for libgit2 in C | N/A |
| hfb | ? | √ | ? | √ | ? | **H**ello **f**ixed **b**udget is a sample UI for calculating budget using fixed formula | ![](docs/img/hello-fixed-budget_mac.jpg) |
| hgc | ? | ? | ? | √ | ? | **H**ello **g**it **c**lone is a sample UI for cloning a repository over HTTP(s) | ![](docs/img/hello-git-clone_mac.jpg) |
| hgp | ? | ? | ? | √ | ? | **H**ello **g**it **p**ush is a sample UI for pulling, committing, and then pushing the changes | ![](docs/img/hello-git-push_mac.jpg) |
| hp | ? | √ | ? | √ | √ | **H**ello **p**latform is a simple UI to validate platform support | ![](docs/img/hello-platform_ios.jpg) |
| hs | ? | √ | ? | √ | ? | **H**ello **s**ync is a sample UI for depicting synchronization state  | ![](docs/img/hello-sync_ios.jpg) |
| other | ? | √ | ? | √ | √ | **other** contains generic functions like printing to stderr | N/A |
| sync | ? | √ | ? | √ | ? | **Sync** controls the Sync button | N/A |
| umbri | X | ? | ? | √ | ? | **Um**brella C **bri**dge to have single import for all C components like `diabri`, `gitbri` and so on | N/A |

## Build prerequisites

Git Budget is a cross-platform application with shared logic in Swift
driven by [Dialect](https://github.com/OGStudio/dialect)

### iOS

* Install Xcode 26+
* Install XcodeGen

    `brew install xcodegen`

**Note**: Users in Russia may need a VPN for the initial clone. Gitea downloads stalled near [16 KB][isp-throttling] in our tests.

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

[isp-throttling]: https://blog.cloudflare.com/russian-internet-users-are-unable-to-access-the-open-internet/
[vs]: https://www.swift.org/install/windows/
[w11-dev-mode]: docs/img/w11-dev-mode.jpg
