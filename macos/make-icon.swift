import AppKit
import Foundation

let size = 1024
let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
    bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
let shape = NSBezierPath(roundedRect: NSRect(x: 64, y: 64, width: 896, height: 896),
                         xRadius: 200, yRadius: 200)
shape.addClip()
NSGradient(starting: NSColor(calibratedRed: 0.29, green: 0.23, blue: 0.72, alpha: 1),
           ending: NSColor(calibratedRed: 0.09, green: 0.10, blue: 0.24, alpha: 1))!
    .draw(in: shape, angle: -55)
let text = NSAttributedString(string: "GT+", attributes: [
    .font: NSFont.systemFont(ofSize: 265, weight: .heavy),
    .foregroundColor: NSColor.white
])
let bounds = text.size()
text.draw(at: NSPoint(x: (1024 - bounds.width) / 2, y: 430))
NSColor(calibratedRed: 0.37, green: 0.88, blue: 0.94, alpha: 1).setFill()
NSBezierPath(roundedRect: NSRect(x: 226, y: 310, width: 572, height: 24),
             xRadius: 12, yRadius: 12).fill()
NSGraphicsContext.restoreGraphicsState()
try bitmap.representation(using: .png, properties: [:])!
    .write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
