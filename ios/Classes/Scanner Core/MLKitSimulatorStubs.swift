//
//  MLKitSimulatorStubs.swift
//  card_scanner
//
//  Google ML Kit (MLImage) ships no arm64 iOS-simulator slice, so it cannot be
//  linked into an arm64 simulator build. These no-op stubs stand in for the
//  MLKit text-recognition types on the simulator so the plugin still compiles
//  and links. Card scanning is inert on the simulator (which has no camera);
//  real MLKit is used on physical devices.
//

#if targetEnvironment(simulator)
import Foundation
import CoreMedia
import UIKit

final class Text {
    let blocks: [TextBlock] = []
}

final class TextBlock {
    let text: String = ""
    let lines: [TextLine] = []
}

final class TextLine {
    let text: String = ""
}

final class VisionImage {
    var orientation: UIImage.Orientation = .up
    init(buffer: CMSampleBuffer) {}
}

final class TextRecognizer {
    static func textRecognizer() -> TextRecognizer { TextRecognizer() }
    func results(in image: VisionImage) throws -> Text { Text() }
}
#endif
