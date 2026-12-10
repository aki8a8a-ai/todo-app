import AppKit
let S = 1024
let cs = CGColorSpaceCreateDeviceRGB()
let ctx = CGContext(data: nil, width: S, height: S, bitsPerComponent: 8, bytesPerRow: 0, space: cs, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
ctx.setFillColor(CGColor(red: 0.027, green: 0.012, blue: 0.055, alpha: 1)); ctx.fill(CGRect(x: 0, y: 0, width: S, height: S))
func c(_ r: CGFloat,_ g: CGFloat,_ b: CGFloat) -> CGColor { CGColor(red: r, green: g, blue: b, alpha: 1) }
let grad = CGGradient(colorsSpace: cs, colors: [c(0.71,0.42,1), c(0.17,1,0.53), c(1,0.9,0), c(1,0.3,0.3)] as CFArray, locations: [0,0.36,0.68,1])!
// ring
let center = CGPoint(x: 512, y: 512)
ctx.saveGState()
ctx.setLineWidth(96); ctx.setLineCap(.round)
ctx.addArc(center: center, radius: 320, startAngle: .pi/2, endAngle: -.pi*1.25, clockwise: true)
ctx.replacePathWithStrokedPath(); ctx.clip()
ctx.drawLinearGradient(grad, start: CGPoint(x: 160, y: 900), end: CGPoint(x: 880, y: 140), options: [])
ctx.restoreGState()
// check mark
ctx.saveGState()
ctx.setLineWidth(84); ctx.setLineCap(.round); ctx.setLineJoin(.round)
ctx.move(to: CGPoint(x: 372, y: 506)); ctx.addLine(to: CGPoint(x: 476, y: 404)); ctx.addLine(to: CGPoint(x: 668, y: 628))
ctx.replacePathWithStrokedPath(); ctx.clip()
ctx.drawLinearGradient(grad, start: CGPoint(x: 360, y: 640), end: CGPoint(x: 680, y: 400), options: [])
ctx.restoreGState()
let img = ctx.makeImage()!
let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: CommandLine.arguments[1]) as CFURL, "public.png" as CFString, 1, nil)!
CGImageDestinationAddImage(dest, img, nil); CGImageDestinationFinalize(dest)
