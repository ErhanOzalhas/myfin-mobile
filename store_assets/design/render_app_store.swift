import AppKit
import Foundation

let canvasSize = NSSize(width: 1290, height: 2796)
let workspace = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let backgroundURL = workspace.appendingPathComponent("store_assets/design/myfin-abstract-background.png")

struct Creative {
    let source: String
    let output: String
    let eyebrow: String
    let headline: [String]
    let body: String
    let phoneY: CGFloat
    let angle: CGFloat
    let secondarySource: String?
}

let creatives = [
    Creative(
        source: "store_assets/source/02-portfolio.png",
        output: "store_assets/app_store/tr/01-yatirimlarin-tek-bir-yerde.png",
        eyebrow: "MYFIN • AKILLI YATIRIM TAKİBİ",
        headline: ["Yatırımların.", "Tek bir yerde."],
        body: "Tüm varlıklarını, nakdini ve performansını\ntek bakışta gör.",
        phoneY: 1940,
        angle: 0,
        secondarySource: nil
    ),
    Creative(
        source: "store_assets/source/02-intelligence.png",
        output: "store_assets/app_store/tr/02-rakamlarin-otesinde-anla.png",
        eyebrow: "MYFIN INTELLIGENCE",
        headline: ["Portföyünü", "rakamların ötesinde", "anla."],
        body: "Riskini, çeşitliliğini ve piyasa görünümünü\nAI destekli analizlerle keşfet.",
        phoneY: 1870,
        angle: 0,
        secondarySource: nil
    ),
    Creative(
        source: "store_assets/source/02-portfolio.png",
        output: "store_assets/app_store/tr/03-dagilimini-gor-dengeni-koru.png",
        eyebrow: "PORTFÖY DAĞILIMI",
        headline: ["Dağılımını gör.", "Dengeni koru."],
        body: "Varlık dağılımını ve portföy dengesini\ntek ekranda incele.",
        phoneY: 1935,
        angle: -7,
        secondarySource: "store_assets/source/02-intelligence.png"
    ),
    Creative(
        source: "store_assets/source/02-intelligence.png",
        output: "store_assets/app_store/tr/04-ai-portfoyunu-yorumlasin.png",
        eyebrow: "MYFIN AI",
        headline: ["AI portföyünü", "seninle yorumlasın."],
        body: "Verilerini anlamlı içgörülere dönüştür;\nrisklerini ve fırsatlarını keşfet.",
        phoneY: 1940,
        angle: 0,
        secondarySource: nil
    ),
    Creative(
        source: "store_assets/source/current-check.png",
        output: "store_assets/app_store/tr/05-piyasayi-kacirmadan-takip-et.png",
        eyebrow: "CANLI PORTFÖY TAKİBİ",
        headline: ["Piyasayı kaçırmadan", "takip et."],
        body: "Değişimleri, toplam değeri ve performansı\nanlık görünümle izle.",
        phoneY: 1940,
        angle: 7,
        secondarySource: "store_assets/source/02-portfolio.png"
    ),
    Creative(
        source: "store_assets/source/02-portfolio.png",
        output: "store_assets/app_store/tr/06-her-varligin-hikayesini-gor.png",
        eyebrow: "DETAYLI VARLIK GÖRÜNÜMÜ",
        headline: ["Her varlığın", "hikâyesini gör."],
        body: "Maliyetini, güncel değerini ve getirini\naynı yerde takip et.",
        phoneY: 1940,
        angle: 0,
        secondarySource: nil
    ),
    Creative(
        source: "store_assets/source/02-intelligence.png",
        output: "store_assets/app_store/tr/07-raporlarini-saniyeler-icinde-hazirla.png",
        eyebrow: "AKILLI ANALİZ",
        headline: ["Raporlarını", "saniyeler içinde hazırla."],
        body: "Portföy görünümünü anlaşılır analizlerle\nkararlarına taşı.",
        phoneY: 1935,
        angle: -6,
        secondarySource: "store_assets/source/04-premium.png"
    ),
    Creative(
        source: "store_assets/source/04-premium.png",
        output: "store_assets/app_store/tr/08-farkli-hedefler-tek-hesap.png",
        eyebrow: "MYFIN PREMIUM",
        headline: ["Farklı hedefler.", "Tek bir MyFin."],
        body: "Daha fazla profil, AI kredisi ve gelişmiş\naraçlarla portföyünü büyüt.",
        phoneY: 1940,
        angle: 0,
        secondarySource: nil
    ),
]

func color(_ hex: UInt32, alpha: CGFloat = 1) -> NSColor {
    NSColor(
        red: CGFloat((hex >> 16) & 0xff) / 255,
        green: CGFloat((hex >> 8) & 0xff) / 255,
        blue: CGFloat(hex & 0xff) / 255,
        alpha: alpha
    )
}

func drawText(
    _ text: String,
    in rect: NSRect,
    font: NSFont,
    color: NSColor,
    alignment: NSTextAlignment = .left,
    lineHeight: CGFloat? = nil,
    kern: CGFloat = 0
) {
    let paragraph = NSMutableParagraphStyle()
    paragraph.alignment = alignment
    paragraph.lineBreakMode = .byWordWrapping
    if let lineHeight {
        paragraph.minimumLineHeight = lineHeight
        paragraph.maximumLineHeight = lineHeight
    }
    let attributes: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: color,
        .paragraphStyle: paragraph,
        .kern: kern,
    ]
    NSAttributedString(string: text, attributes: attributes).draw(in: rect)
}

func imageFromFile(_ path: String) -> NSImage {
    guard let image = NSImage(contentsOfFile: path) else {
        fatalError("Görsel açılamadı: \(path)")
    }
    return image
}

func drawPhone(_ phoneImage: NSImage, in phoneRect: NSRect, angle: CGFloat) {
    NSGraphicsContext.saveGraphicsState()
    let transform = NSAffineTransform()
    transform.translateX(by: phoneRect.midX, yBy: phoneRect.midY)
    transform.rotate(byDegrees: angle)
    transform.translateX(by: -phoneRect.midX, yBy: -phoneRect.midY)
    transform.concat()

    NSGraphicsContext.saveGraphicsState()
    let shadow = NSShadow()
    shadow.shadowColor = color(0x001B2B, alpha: 0.38)
    shadow.shadowBlurRadius = 50
    shadow.shadowOffset = NSSize(width: 0, height: -22)
    shadow.set()
    let framePath = NSBezierPath(
        roundedRect: phoneRect.insetBy(dx: -16, dy: -16),
        xRadius: 84,
        yRadius: 84
    )
    color(0x06172B).setFill()
    framePath.fill()
    NSGraphicsContext.restoreGraphicsState()

    NSGraphicsContext.saveGraphicsState()
    let clip = NSBezierPath(roundedRect: phoneRect, xRadius: 70, yRadius: 70)
    clip.addClip()
    phoneImage.draw(
        in: phoneRect,
        from: NSRect(origin: .zero, size: phoneImage.size),
        operation: .sourceOver,
        fraction: 1
    )
    NSGraphicsContext.restoreGraphicsState()
    NSGraphicsContext.restoreGraphicsState()
}

func render(_ creative: Creative) {
    guard
        let bitmap = NSBitmapImageRep(
            bitmapDataPlanes: nil,
            pixelsWide: Int(canvasSize.width),
            pixelsHigh: Int(canvasSize.height),
            bitsPerSample: 8,
            samplesPerPixel: 4,
            hasAlpha: true,
            isPlanar: false,
            colorSpaceName: .deviceRGB,
            bytesPerRow: 0,
            bitsPerPixel: 0
        )
    else {
        fatalError("Bitmap oluşturulamadı")
    }
    bitmap.size = canvasSize

    NSGraphicsContext.saveGraphicsState()
    guard let context = NSGraphicsContext(bitmapImageRep: bitmap) else {
        fatalError("Çizim bağlamı oluşturulamadı")
    }
    NSGraphicsContext.current = context

    let fullRect = NSRect(origin: .zero, size: canvasSize)
    color(0xF7FAFC).setFill()
    fullRect.fill()

    let background = imageFromFile(backgroundURL.path)
    background.draw(
        in: fullRect,
        from: NSRect(origin: .zero, size: background.size),
        operation: .sourceOver,
        fraction: 0.92
    )

    let topWash = NSGradient(colors: [
        color(0xF9FCFE, alpha: 0.98),
        color(0xF9FCFE, alpha: 0.90),
        color(0xF9FCFE, alpha: 0.05),
    ])!
    topWash.draw(
        in: NSRect(x: 0, y: 1570, width: 1290, height: 1226),
        angle: 90
    )

    let eyebrowRect = NSRect(x: 104, y: 2580, width: 1080, height: 62)
    drawText(
        creative.eyebrow,
        in: eyebrowRect,
        font: .systemFont(ofSize: 31, weight: .semibold),
        color: color(0x087FA4),
        kern: 2.4
    )

    let headlineFontSize: CGFloat = creative.headline.count == 3 ? 82 : 96
    let headlineLineHeight: CGFloat = creative.headline.count == 3 ? 94 : 110
    let headlineHeight = headlineLineHeight * CGFloat(creative.headline.count) + 20
    let headlineRect = NSRect(
        x: 96,
        y: 2525 - headlineHeight,
        width: 1100,
        height: headlineHeight
    )
    drawText(
        creative.headline.joined(separator: "\n"),
        in: headlineRect,
        font: .systemFont(ofSize: headlineFontSize, weight: .bold),
        color: color(0x07162E),
        lineHeight: headlineLineHeight,
        kern: -1.7
    )

    let bodyY = creative.headline.count == 3 ? 2075 : 2190
    drawText(
        creative.body,
        in: NSRect(x: 102, y: CGFloat(bodyY), width: 1070, height: 130),
        font: .systemFont(ofSize: 39, weight: .regular),
        color: color(0x52657A),
        lineHeight: 53
    )

    let accentRect = NSRect(x: 102, y: CGFloat(bodyY - 52), width: 118, height: 9)
    let accent = NSBezierPath(roundedRect: accentRect, xRadius: 5, yRadius: 5)
    color(0x03A4C7).setFill()
    accent.fill()

    let phoneImage = imageFromFile(workspace.appendingPathComponent(creative.source).path)
    if let secondarySource = creative.secondarySource {
        let backImage = imageFromFile(workspace.appendingPathComponent(secondarySource).path)
        let backWidth: CGFloat = 720
        let backHeight = backWidth * backImage.size.height / backImage.size.width
        let backRect = NSRect(
            x: -80,
            y: creative.phoneY - backHeight - 70,
            width: backWidth,
            height: backHeight
        )
        drawPhone(backImage, in: backRect, angle: creative.angle > 0 ? -9 : 9)

        let phoneWidth: CGFloat = 790
        let phoneHeight = phoneWidth * phoneImage.size.height / phoneImage.size.width
        let phoneRect = NSRect(
            x: 520,
            y: creative.phoneY - phoneHeight,
            width: phoneWidth,
            height: phoneHeight
        )
        drawPhone(phoneImage, in: phoneRect, angle: creative.angle)
    } else {
        let phoneWidth: CGFloat = 1030
        let phoneHeight = phoneWidth * phoneImage.size.height / phoneImage.size.width
        let phoneRect = NSRect(
            x: (canvasSize.width - phoneWidth) / 2,
            y: creative.phoneY - phoneHeight,
            width: phoneWidth,
            height: phoneHeight
        )
        drawPhone(phoneImage, in: phoneRect, angle: creative.angle)
    }

    let outputURL = workspace.appendingPathComponent(creative.output)
    try! FileManager.default.createDirectory(
        at: outputURL.deletingLastPathComponent(),
        withIntermediateDirectories: true
    )
    guard let png = bitmap.representation(using: .png, properties: [:]) else {
        fatalError("PNG üretilemedi")
    }
    try! png.write(to: outputURL)
    print(outputURL.path)
    NSGraphicsContext.restoreGraphicsState()
}

for creative in creatives {
    render(creative)
}
