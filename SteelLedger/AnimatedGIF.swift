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
        let firstFrame = isAnimatingWhenMade ? 0 : Self.heldFrame
        let options = [kCGImageAnimationStartIndex: firstFrame] as CFDictionary
        CGAnimateImageAtURLWithBlock(url as CFURL, options) { [weak view] _, frame, stop in
            view?.image = UIImage(cgImage: frame)
            stop.pointee = view == nil || !isAnimatingWhenMade
        }
        return view
    }

    func updateUIView(_ view: UIImageView, context: Context) {}

    func sizeThatFits(_ size: ProposedViewSize, uiView: UIImageView, context: Context) -> CGSize? {
        size.replacingUnspecifiedDimensions(by: CGSize(width: 480, height: 240))
    }
}
