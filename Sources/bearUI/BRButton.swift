#if canImport(UIKit)
import UIKit

/// UIButton opinionado para acelerar prototipos usando el design system BR.
///
/// ## Ejemplo rápido
/// ```swift
/// let button = BRButton(title: "Continuar", preset: .primary)
/// button.onTap {
///     print("tap")
/// }
/// ```
public final class BRButton: UIButton {
    /// Estilo visual aplicable al botón.
    public struct Style {
        public let backgroundColor: UIColor
        public let foregroundColor: UIColor
        public let disabledBackgroundColor: UIColor
        public let cornerRadius: CGFloat
        public let font: UIFont
        public let contentInsets: NSDirectionalEdgeInsets

        public init(
            backgroundColor: UIColor,
            foregroundColor: UIColor,
            disabledBackgroundColor: UIColor,
            cornerRadius: CGFloat = 12,
            font: UIFont = .systemFont(ofSize: 17, weight: .semibold),
            contentInsets: NSDirectionalEdgeInsets = .init(top: 12, leading: 16, bottom: 12, trailing: 16)
        ) {
            self.backgroundColor = backgroundColor
            self.foregroundColor = foregroundColor
            self.disabledBackgroundColor = disabledBackgroundColor
            self.cornerRadius = cornerRadius
            self.font = font
            self.contentInsets = contentInsets
        }
    }

    /// Presets listos para usar en POCs.
    public enum Preset {
        case primary
        case secondary
        case destructive

        var style: Style {
            switch self {
            case .primary:
                return .init(
                    backgroundColor: .systemBlue,
                    foregroundColor: .white,
                    disabledBackgroundColor: .systemBlue.withAlphaComponent(0.4)
                )
            case .secondary:
                return .init(
                    backgroundColor: .systemGray5,
                    foregroundColor: .label,
                    disabledBackgroundColor: .systemGray4
                )
            case .destructive:
                return .init(
                    backgroundColor: .systemRed,
                    foregroundColor: .white,
                    disabledBackgroundColor: .systemRed.withAlphaComponent(0.4)
                )
            }
        }
    }

    private var tapHandler: (() -> Void)?

    public init(title: String, preset: Preset = .primary) {
        super.init(frame: .zero)
        commonInit()
        setTitle(title, for: .normal)
        apply(style: preset.style)
    }

    public override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Asocia una acción al toque del botón sin necesidad de target/action externo.
    public func onTap(_ handler: @escaping () -> Void) {
        tapHandler = handler
    }

    /// Aplica un estilo completo del design system.
    public func apply(style: Style) {
        var configuration = UIButton.Configuration.filled()
        configuration.baseBackgroundColor = style.backgroundColor
        configuration.baseForegroundColor = style.foregroundColor
        configuration.background.cornerRadius = style.cornerRadius
        configuration.contentInsets = .init(
            top: style.contentInsets.top,
            leading: style.contentInsets.leading,
            bottom: style.contentInsets.bottom,
            trailing: style.contentInsets.trailing
        )

        configuration.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = style.font
            return outgoing
        }

        self.configuration = configuration

        let disabledColor = style.disabledBackgroundColor
        configurationUpdateHandler = { button in
            guard var updatedConfiguration = button.configuration else { return }
            updatedConfiguration.baseBackgroundColor = button.isEnabled ? style.backgroundColor : disabledColor
            button.configuration = updatedConfiguration
        }
    }

    private func commonInit() {
        translatesAutoresizingMaskIntoConstraints = false
        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }

    @objc private func handleTap() {
        tapHandler?()
    }
}
#endif
