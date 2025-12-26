# Eitri iOS Code Scanner

## Installation via Swift Package Manager (Xcode)

1. Open the main project or workspace in Xcode.
2. Go to `File > Add Packages...`.
3. Enter the URL for this repository (<https://github.com/Calindra/eitri-ios-code-scanner>) when prompted.
4. Ensure the `EitriCodeScanner` product is added to the main target.

## Camera permission strings

To use this module some configurations are needed

Add the following key to the target's `Info.plist` with a user-facing explanation:

- Privacy - Camera Usage Description

## Registering code scanner module

```swift
import CodeScannerModule

// [...]

let eitriMachineContext = EitriMachineInstanceManager.start()

// get main eitri-machine instance
let mainEitriMachine = eitriMachineContext.mainMachine

// configure
mainEitriMachine.configure(
  // configure params
)

//register modules
mainEitriMachine.modules.register(module: CodeScannerModule())
```

## How to use the module in your eitri-apps

[Bifrost Code Scanner API reference](https://cdn.83io.com.br/library/eitri-bifrost/doc/latest/classes/_internal_.CodeScanner.html).
