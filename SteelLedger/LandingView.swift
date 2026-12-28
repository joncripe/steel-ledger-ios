import SwiftUI

struct LandingView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @ScaledMetric(relativeTo: .largeTitle) private var titleTracking: CGFloat = 34 * 0.04

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                if let url = Bundle.main.url(forResource: "hello-there", withExtension: "gif") {
                    hello(url)
                }
                Text("The Steel Ledger")
                    .font(.largeTitle.bold())
                    .tracking(titleTracking)
                    .accessibilityAddTraits(.isHeader)
                    .padding(.top, 20)
                Text("Something is being forged here.")
                    .padding(.top, 8)
            }
            .multilineTextAlignment(.center)
            .foregroundStyle(Color(red: 223 / 255, green: 230 / 255, blue: 236 / 255))
            .padding(32)
            .frame(maxWidth: .infinity)
        }
        .scrollBounceBehavior(.basedOnSize)
        .defaultScrollAnchor(.center, for: .alignment)
        .background {
            Backdrop()
                .ignoresSafeArea()
        }
    }

    private func hello(_ url: URL) -> some View {
        let corners = RoundedRectangle(cornerRadius: 12)
        return AnimatedGIF(url: url, isAnimatingWhenMade: !reduceMotion)
            .id(reduceMotion)
            .aspectRatio(2, contentMode: .fit)
            .frame(maxWidth: 480)
            .clipShape(corners)
            .accessibilityElement()
            .accessibilityLabel("Hello there")
            .accessibilityAddTraits(.isImage)
            .background {
                corners
                    .fill(.black)
                    .shadow(color: .black.opacity(0.5), radius: 15, y: 8)
            }
    }
}

private struct Backdrop: View {
    var body: some View {
        GeometryReader { proxy in
            let farthestCorner = hypot(proxy.size.width / 2, proxy.size.height * 0.65)
            RadialGradient(
                colors: [
                    Color(red: 43 / 255, green: 53 / 255, blue: 64 / 255),
                    Color(red: 18 / 255, green: 22 / 255, blue: 27 / 255),
                ],
                center: UnitPoint(x: 0.5, y: 0.35),
                startRadius: 0,
                endRadius: farthestCorner * 0.7
            )
        }
    }
}

#Preview {
    LandingView()
}
