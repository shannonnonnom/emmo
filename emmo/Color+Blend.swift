import SwiftUI

extension Color {
    // 權重混色（預設 50/50）
    static func blend(_ a: Color, _ b: Color, weights: (Int, Int)? = nil) -> Color {
        let wa = CGFloat(weights?.0 ?? 1)
        let wb = CGFloat(weights?.1 ?? 1)
        let total = max(wa + wb, 0.0001)

        let (ra, ga, ba, aa) = a.rgbaComponents()
        let (rb, gb, bb, ab) = b.rgbaComponents()

        let r = (ra * wa + rb * wb) / total
        let g = (ga * wa + gb * wb) / total
        let bl = (ba * wa + bb * wb) / total
        let al = (aa * wa + ab * wb) / total

        return Color(red: Double(r), green: Double(g), blue: Double(bl), opacity: Double(al))
    }

    // 嘗試以 sRGB 抽取 RGBA（在 iOS 上透過 UIColor）
    private func rgbaComponents() -> (CGFloat, CGFloat, CGFloat, CGFloat) {
        #if canImport(UIKit)
        let ui = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        if ui.getRed(&r, &g, &b, &a) {
            return (r, g, b, a)
        }
        // 若無法解析，退回白色
        return (1, 1, 1, 1)
        #elseif canImport(AppKit)
        let ns = NSColor(self)
        let color = ns.usingColorSpace(.sRGB) ?? ns
        return (color.redComponent, color.greenComponent, color.blueComponent, color.alphaComponent)
        #else
        return (1, 1, 1, 1)
        #endif
    }
}

