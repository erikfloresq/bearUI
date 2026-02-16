# AGENT.md - Guide for Building POCs with bearUI

## Objective
This guide tells an AI agent how to work with this library and generate UIKit POCs with minimal hallucination.

The library has exactly 3 UI components:
- `BRButton`
- `BRImage`
- `BRStack`

Target:
- iOS 15+
- UIKit
- Swift Package: `bearUI`

## Source of Truth (Read in this order)
Before answering or generating code, read these files:
1. `/Users/erikflores/projects/ia/bearUI/Sources/bearUI/BRButton.swift`
2. `/Users/erikflores/projects/ia/bearUI/Sources/bearUI/BRImage.swift`
3. `/Users/erikflores/projects/ia/bearUI/Sources/bearUI/BRStack.swift`
4. `/Users/erikflores/projects/ia/bearUI/Docs/AgentExamples.md`
5. `/Users/erikflores/projects/ia/bearUI/README.md`

If a user asks for something not present in these files, explicitly say it is not implemented.
Do not invent APIs.

## Hard Rules (Anti-Hallucination)
1. Never claim a method/property exists unless it appears in source code.
2. Never use SwiftUI unless user explicitly asks for SwiftUI migration.
3. Prefer `UIViewController` examples that compile in UIKit.
4. If uncertain, state uncertainty and provide a safe fallback.
5. Do not invent themes, tokens, icon packs, analytics hooks, or networking layers that are not in the package.
6. When writing examples, import exactly:
   - `import UIKit`
   - `import bearUI`
7. When using remote images in reusable views (cells), cancel previous requests with `cancelImageRequest()` in `prepareForReuse`.

## API Contract (Use only these entry points)

### BRButton
Constructors:
- `BRButton(title: String, preset: BRButton.Preset = .primary)`

Main API:
- `onTap(_ handler: @escaping () -> Void)`
- `apply(style: BRButton.Style)`

Presets:
- `.primary`
- `.secondary`
- `.destructive`

### BRImage
Constructors:
- `BRImage(pipeline: BRImageDownloading = BRImagePipeline.shared, contentMode: UIView.ContentMode = .scaleAspectFill, clipsToBounds: Bool = true)`

Main API:
- `setImage(from url: URL?, placeholder: UIImage? = nil, animated: Bool = true)`
- `cancelImageRequest()`

Support types:
- `BRImagePipeline.shared`
- `BRImageDownloading`
- `BRImageError`

### BRStack
Constructors:
- `BRStack(axis: NSLayoutConstraint.Axis = .vertical, spacing: CGFloat = 8, alignment: UIStackView.Alignment = .fill, distribution: UIStackView.Distribution = .fill)`

Main API:
- `addArrangedSubview(_ view: UIView)`
- `addArrangedSubviews(_ views: [UIView])`
- `removeAllArrangedSubviews()`
- `setSpacing(_ spacing: CGFloat)`
- `stackView` (exposed `UIStackView`)

## POC Generation Workflow
1. Clarify screen goal (onboarding, login, feed, detail, settings).
2. Build a root `UIViewController`.
3. Use `BRStack` as primary layout container.
4. Use `BRImage` for remote image needs.
5. Use `BRButton` for actions/CTAs.
6. Add Auto Layout constraints for root container and fixed-size elements when needed.
7. Return full, compilable code.

## Output Format for Agent Responses
When user asks for a POC, output in this structure:
1. `Assumptions` (short bullet list)
2. `Implementation` (single Swift code block)
3. `How to use` (where to present/push the `UIViewController`)
4. `Limitations` (only if relevant)

## Safe Prompt Template
Use this template to reduce ambiguity:

"Generate an iOS UIKit POC using bearUI only. Use BRStack as root layout, BRImage for remote image loading, and BRButton for CTAs. Return one complete UIViewController that compiles on iOS 15+. Do not use SwiftUI and do not invent APIs outside bearUI source files."

## Refusal / Correction Policy
If user requests unsupported API (example: `BRCard`, `BRTextField`, `BRGrid`):
1. State it is not part of current package.
2. Offer nearest valid alternative with existing components.
3. If needed, suggest creating a new component explicitly as a future task.

## Quality Checklist Before Sending Code
- Uses UIKit + bearUI imports.
- Uses only existing bearUI APIs.
- No invented initializers, no invented modifiers.
- Includes constraints and lifecycle placement (`viewDidLoad`).
- If reusable view: cancels pending image loads.
- Code is complete and copy-paste compilable.
