# Agent Examples for bearUI

Este archivo contiene ejemplos listos para que un agente aprenda el patron de construccion de POCs con UIKit + bearUI.

## Ejemplo 1: Pantalla de onboarding

```swift
import UIKit
import bearUI

final class OnboardingViewController: UIViewController {
    private let imageView = BRImage(contentMode: .scaleAspectFill)
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Build fast iOS POCs with bearUI components."
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private lazy var continueButton: BRButton = {
        let button = BRButton(title: "Continue", preset: .primary)
        button.onTap { [weak self] in
            self?.didTapContinue()
        }
        return button
    }()

    private lazy var contentStack = BRStack(axis: .vertical, spacing: 16)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        imageView.setImage(
            from: URL(string: "https://picsum.photos/800/400"),
            placeholder: UIImage(systemName: "photo")
        )
        imageView.heightAnchor.constraint(equalToConstant: 220).isActive = true

        contentStack.addArrangedSubviews([
            imageView,
            titleLabel,
            subtitleLabel,
            continueButton
        ])

        view.addSubview(contentStack)

        NSLayoutConstraint.activate([
            contentStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            contentStack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func didTapContinue() {
        print("Continue tapped")
    }
}
```

## Ejemplo 2: Celda reusable con BRImage

```swift
import UIKit
import bearUI

final class FeedCell: UITableViewCell {
    static let reuseIdentifier = "FeedCell"

    private let postImage = BRImage(contentMode: .scaleAspectFill)
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let textStack = BRStack(axis: .vertical, spacing: 4)
    private let rootStack = BRStack(axis: .horizontal, spacing: 12, alignment: .center)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        postImage.cancelImageRequest()
        postImage.image = UIImage(systemName: "photo")
    }

    func configure(with title: String, subtitle: String, imageURL: URL?) {
        titleLabel.text = title
        subtitleLabel.text = subtitle
        postImage.setImage(from: imageURL, placeholder: UIImage(systemName: "photo"))
    }

    private func configureUI() {
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        subtitleLabel.font = .systemFont(ofSize: 14)
        subtitleLabel.textColor = .secondaryLabel

        postImage.widthAnchor.constraint(equalToConstant: 72).isActive = true
        postImage.heightAnchor.constraint(equalToConstant: 72).isActive = true
        postImage.layer.cornerRadius = 8

        textStack.addArrangedSubviews([titleLabel, subtitleLabel])
        rootStack.addArrangedSubviews([postImage, textStack])

        contentView.addSubview(rootStack)
        NSLayoutConstraint.activate([
            rootStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            rootStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            rootStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            rootStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
}
```

## Prompt template para agentes

```text
Genera una POC UIKit para iOS usando el paquete bearUI.
Restricciones:
1) Usa BRStack para layout principal.
2) Usa BRImage para cualquier imagen remota.
3) Usa BRButton para acciones CTA.
4) No uses SwiftUI.
5) Entrega un UIViewController completo y compilable.
```
