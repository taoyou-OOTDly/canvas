# Canvas Editor

SwiftUI lookbook canvas editor showcasing layered gradients, draggable elements, and configurable typography controls.

## Overview

The app ships as a Swift Package Manager based iOS application (`Package.swift`). Opening the package in Xcode (14+) will generate an iOS app target that presents:

* A curated template picker with gradient previews.
* A canvas stage with draggable, rotatable, and scalable elements.
* An inspector to tweak text, symbol, color, and shadow settings.
* Action controls for duplicating/deleting elements and toggling layout guides.

## Getting Started

1. Open the project in Xcode via `Package.swift`.
2. Choose the *CanvasEditor* scheme and target an iOS 15+ simulator or device.
3. Run the app to experiment with the lookbook editor.

> **Note:** The package relies on SwiftUI and SF Symbols, so building requires macOS with the latest Xcode toolchain.
