# bearUI

Biblioteca UIKit para iOS distribuida como Swift Package Manager.

Incluye 3 componentes base del design system:
- `BRButton`
- `BRImage`
- `BRStack`

## Instalacion (Swift Package Manager)

En Xcode:
1. `File > Add Package Dependencies...`
2. Agrega el repositorio de `bearUI`.
3. Importa el modulo en tu codigo:

```swift
import bearUI
```

## Componentes

### BRButton
Boton reusable con presets (`primary`, `secondary`, `destructive`) y API simple para manejar taps.

```swift
let ctaButton = BRButton(title: "Guardar", preset: .primary)
ctaButton.onTap {
    print("Guardar accion")
}
```

Personalizacion con estilo:

```swift
let customStyle = BRButton.Style(
    backgroundColor: .black,
    foregroundColor: .white,
    disabledBackgroundColor: .darkGray,
    cornerRadius: 16,
    font: .systemFont(ofSize: 15, weight: .bold)
)

let customButton = BRButton(title: "Custom")
customButton.apply(style: customStyle)
```

### BRImage
`UIImageView` para descarga asincorna de imagenes con cache en memoria.

```swift
let heroImage = BRImage(contentMode: .scaleAspectFill)
heroImage.setImage(
    from: URL(string: "https://picsum.photos/600/300"),
    placeholder: UIImage(systemName: "photo")
)
```

Cancelar carga cuando sea necesario (por ejemplo en `prepareForReuse` de una celda):

```swift
heroImage.cancelImageRequest()
```

### BRStack
Wrapper de `UIStackView` para construir layouts verticales/horizontales de forma mas limpia.

```swift
let stack = BRStack(axis: .vertical, spacing: 12)
stack.addArrangedSubviews([
    titleLabel,
    subtitleLabel,
    ctaButton
])
```

## Guia para agentes (aprendizaje por ejemplos)

Si quieres que un agente genere POCs con este design system:
1. Haz que el agente use **solo** `BRButton`, `BRImage` y `BRStack` para UI base.
2. Dale ejemplos completos por pantalla (ver `Docs/AgentExamples.md`).
3. Pidele que siempre comience por un `UIViewController` y compose su jerarquia con `BRStack`.

Patron recomendado para prompts de agente:
- "Construye una POC de pantalla X usando `BRStack` como layout principal, `BRImage` para imagen remota y `BRButton` para acciones. No uses SwiftUI."

## Requisitos
- iOS 15+
- UIKit
