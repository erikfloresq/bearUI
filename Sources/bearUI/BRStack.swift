#if canImport(UIKit)
import UIKit

/// Wrapper de `UIStackView` con API simple para construir layouts rápidos.
///
/// ## Ejemplo rápido
/// ```swift
/// let stack = BRStack(axis: .vertical, spacing: 12)
/// stack.addArrangedSubviews([titleLabel, subtitleLabel, actionButton])
/// ```
public final class BRStack: UIView {
    public let stackView: UIStackView

    public init(
        axis: NSLayoutConstraint.Axis = .vertical,
        spacing: CGFloat = 8,
        alignment: UIStackView.Alignment = .fill,
        distribution: UIStackView.Distribution = .fill
    ) {
        self.stackView = UIStackView()
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        setup(axis: axis, spacing: spacing, alignment: alignment, distribution: distribution)
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Agrega una vista como arranged subview.
    public func addArrangedSubview(_ view: UIView) {
        stackView.addArrangedSubview(view)
    }

    /// Agrega varias vistas como arranged subviews.
    public func addArrangedSubviews(_ views: [UIView]) {
        views.forEach(stackView.addArrangedSubview)
    }

    /// Elimina todas las arranged subviews del stack.
    public func removeAllArrangedSubviews() {
        stackView.arrangedSubviews.forEach { view in
            stackView.removeArrangedSubview(view)
            view.removeFromSuperview()
        }
    }

    /// Actualiza el espaciado entre todos los elementos.
    public func setSpacing(_ spacing: CGFloat) {
        stackView.spacing = spacing
    }

    private func setup(
        axis: NSLayoutConstraint.Axis,
        spacing: CGFloat,
        alignment: UIStackView.Alignment,
        distribution: UIStackView.Distribution
    ) {
        stackView.axis = axis
        stackView.spacing = spacing
        stackView.alignment = alignment
        stackView.distribution = distribution
        stackView.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
#endif
