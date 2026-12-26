import ImageIO
import SwiftUI
import UIKit

/// Plays the landing GIF with ImageIO, or holds one frame of it.
///
/// `isAnimating` is read only when the view is made. Change the view's `id` to apply a new value.
struct AnimatedGIF: UIViewRepresentable {
    let url: URL
    let isAnimating: Bool

    func makeUIView(context: Context) -> UIImageView {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        // The words "Hello there" are not in the early frames, so hold a later one.
        let options = [kCGImageAnimationStartIndex: isAnimating ? 0 : 40] as CFDictionary
        // The block runs on the main queue. Playback ends once the view is gone.
        CGAnimateImageAtURLWithBlock(url as CFURL, options) { [weak view] _, frame, stop in
            view?.image = UIImage(cgImage: frame)
            stop.pointee = view == nil || !isAnimating
        }
        return view
    }

    func updateUIView(_ view: UIImageView, context: Context) {}

    // Takes the offered size, not the image's own, which can overflow a narrow screen.
    func sizeThatFits(_ size: ProposedViewSize, uiView: UIImageView, context: Context) -> CGSize? {
        size.replacingUnspecifiedDimensions(by: CGSize(width: 480, height: 240))
    }
}
