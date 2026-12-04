import SpriteKit

/// Data describing a sound placed in the world. Content lives here so scenes
/// and levels can reuse the same factory with different sound layouts.
struct SoundSourceDefinition {
    let fileName: String
    /// Scene coordinates (anchor at the center of the screen).
    let position: CGPoint
    let color: SKColor
    let label: String
    var loops: Bool = true
    var referenceDistance: Float = 30
}

extension SoundSourceDefinition {
    static let forestPOC: [SoundSourceDefinition] = [
        .init(fileName: "cobra.mp3",           position: .init(x: -140, y:    0), color: .systemRed,    label: "cobra"),
        .init(fileName: "sapo.mp3",            position: .init(x:  140, y:    0), color: .systemGreen,  label: "sapo"),
        .init(fileName: "passaro_longe.mp3",   position: .init(x:    0, y:  260), color: .systemBlue,   label: "pássaro longe"),
        .init(fileName: "passaro_dnv.mp3",     position: .init(x:    0, y:   90), color: .systemCyan,   label: "pássaro perto"),
        .init(fileName: "quebrando_galho.mp3", position: .init(x: -120, y: -130), color: .systemOrange, label: "galho"),
        .init(fileName: "agua_caverna.mp3",    position: .init(x:    0, y: -220), color: .systemPurple, label: "caverna"),
    ]
}
