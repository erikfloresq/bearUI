#if canImport(UIKit)
import UIKit

/// Protocolo para abstraer la descarga de imágenes y facilitar pruebas/mocks.
public protocol BRImageDownloading {
    func image(from url: URL) async throws -> UIImage
}

/// Pipeline compartido de imágenes con cache en memoria.
public final class BRImagePipeline: BRImageDownloading {
    public static let shared = BRImagePipeline()

    private let cache = NSCache<NSURL, UIImage>()
    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func image(from url: URL) async throws -> UIImage {
        let key = url as NSURL

        if let cached = cache.object(forKey: key) {
            return cached
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw BRImageError.invalidResponse
        }

        guard let image = UIImage(data: data) else {
            throw BRImageError.decodingFailed
        }

        cache.setObject(image, forKey: key)
        return image
    }
}

public enum BRImageError: Error {
    case invalidResponse
    case decodingFailed
}

/// UIImageView especializada para cargar imágenes remotas de forma asíncrona.
///
/// ## Ejemplo rápido
/// ```swift
/// let avatar = BRImage()
/// avatar.setImage(from: URL(string: "https://picsum.photos/300"), placeholder: UIImage(systemName: "person.crop.circle"))
/// ```
@MainActor
public final class BRImage: UIImageView {
    private var loadingTask: Task<Void, Never>?
    private let pipeline: BRImageDownloading

    public init(
        pipeline: BRImageDownloading = BRImagePipeline.shared,
        contentMode: UIView.ContentMode = .scaleAspectFill,
        clipsToBounds: Bool = true
    ) {
        self.pipeline = pipeline
        super.init(frame: .zero)
        self.contentMode = contentMode
        self.clipsToBounds = clipsToBounds
        translatesAutoresizingMaskIntoConstraints = false
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        loadingTask?.cancel()
    }

    /// Cancela cualquier descarga pendiente.
    public func cancelImageRequest() {
        loadingTask?.cancel()
        loadingTask = nil
    }

    /// Descarga y asigna una imagen desde URL.
    /// - Parameters:
    ///   - url: URL remota.
    ///   - placeholder: Imagen temporal mientras carga.
    ///   - animated: Si `true`, aplica crossfade al mostrar la imagen descargada.
    public func setImage(from url: URL?, placeholder: UIImage? = nil, animated: Bool = true) {
        cancelImageRequest()
        image = placeholder

        guard let url else { return }

        loadingTask = Task { [weak self] in
            guard let self else { return }

            do {
                let downloadedImage = try await pipeline.image(from: url)
                guard !Task.isCancelled else { return }

                if animated {
                    UIView.transition(
                        with: self,
                        duration: 0.2,
                        options: .transitionCrossDissolve,
                        animations: {
                            self.image = downloadedImage
                        }
                    )
                } else {
                    self.image = downloadedImage
                }
            } catch {
                guard !Task.isCancelled else { return }
                self.image = placeholder
            }
        }
    }
}
#endif
