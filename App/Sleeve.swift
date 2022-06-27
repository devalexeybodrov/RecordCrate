import UIKit

enum Sleeve {
    static func image(for id: Int) -> UIImage {
        let colors: [UIColor] = [.systemOrange, .systemIndigo, .systemPink, .systemTeal, .systemBlue, .systemRed]
        let size = CGSize(width: 52, height: 52)
        return UIGraphicsImageRenderer(size: size).image { _ in
            let tint = colors[abs(id % colors.count)]
            tint.setFill()
            UIBezierPath(roundedRect: CGRect(origin: .zero, size: size), cornerRadius: 7).fill()
            UIColor(white: 0.12, alpha: 1).setFill()
            UIBezierPath(ovalIn: CGRect(x: 7, y: 7, width: 38, height: 38)).fill()
            UIColor.white.withAlphaComponent(0.28).setStroke()
            for inset in [10, 13, 16] {
                let rect = CGRect(origin: .zero, size: size).insetBy(dx: CGFloat(inset), dy: CGFloat(inset))
                UIBezierPath(ovalIn: rect).stroke()
            }
            tint.setFill()
            UIBezierPath(ovalIn: CGRect(x: 20, y: 20, width: 12, height: 12)).fill()
        }
    }
}
