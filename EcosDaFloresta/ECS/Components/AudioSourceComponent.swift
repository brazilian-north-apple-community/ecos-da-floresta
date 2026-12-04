import AVFoundation
import GameplayKit

/// A looping (or one-shot) positional sound. Position is read from the
/// entity's `GKSKNodeComponent`, so moving the node moves the sound.
final class AudioSourceComponent: GKComponent {
    let playerNode = AVAudioPlayerNode()
    let audioFile: AVAudioFile?
    let loops: Bool
    let referenceDistance: Float

    var position: AVAudio3DPoint {
        node.map { AVAudio3DPoint(scenePoint: $0.position) } ?? .init(x: 0, y: 0, z: 0)
    }

    init(fileName: String, loops: Bool = true, referenceDistance: Float = 30) {
        self.loops = loops
        self.referenceDistance = referenceDistance
        self.audioFile = Self.loadFile(named: fileName)
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) not supported")
    }

    private static func loadFile(named fileName: String) -> AVAudioFile? {
        let url = URL(fileURLWithPath: fileName)
        let name = url.deletingPathExtension().lastPathComponent
        let ext = url.pathExtension
        let resolved = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: "Audio")
            ?? Bundle.main.url(forResource: name, withExtension: ext)
        assert(resolved != nil, "Audio file not found in bundle: \(fileName)")
        return resolved.flatMap { try? AVAudioFile(forReading: $0) }
    }
}
