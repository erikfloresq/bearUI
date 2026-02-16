import Testing
@testable import bearUI

#if canImport(UIKit)
import UIKit

@Test func brButtonUsesProvidedTitle() async throws {
    let button = BRButton(title: "Hola", preset: .primary)
    #expect(button.title(for: .normal) == "Hola")
}

@Test func brStackAddsArrangedSubviews() async throws {
    let label = UILabel()
    let image = UIImageView()

    let stack = BRStack(axis: .vertical, spacing: 8)
    stack.addArrangedSubviews([label, image])

    #expect(stack.stackView.arrangedSubviews.count == 2)
}
#endif
