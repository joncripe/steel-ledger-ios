import ImageIO
import SwiftUI
import UIKit

struct AnimatedGIF: UIViewRepresentable {
    static let heldFrame = 40

    let url: URL
    let isAnimatingWhenMade: Bool

    func makeUIView(context: Context) -> UIImageView {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        guard isAnimatingWhenMade else {
            view.image = heldImage
            return view
        }
        CGAnimateImageAtURLWithBlock(url as CFURL, nil) { [weak view] _, frame, stop in
            view?.image = UIImage(cgImage: frame)
            stop.pointee = view == nil
        }
        return view
    }

    private var heldImage: UIImage? {
        guard
            let source = CGImageSourceCreateWithURL(url as CFURL, nil),
            let frame = CGImageSourceCreateImageAtIndex(source, Self.heldFrame, nil)
        else { return nil }
        return UIImage(cgImage: frame)
    }

    func updateUIView(_ view: UIImageView, context: Context) {}

    func sizeThatFits(_ size: ProposedViewSize, uiView: UIImageView, context: Context) -> CGSize? {
        size.replacingUnspecifiedDimensions(by: CGSize(width: 480, height: 240))
    }
}
