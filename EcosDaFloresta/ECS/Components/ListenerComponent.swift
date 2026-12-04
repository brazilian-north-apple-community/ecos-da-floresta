import AVFoundation
import GameplayKit

/// Marks the entity whose node is the "ears" of the spatial audio.
/// Position and orientation are read from the entity's `GKSKNodeComponent`.
final class ListenerComponent: GKComponent {
    var position: AVAudio3DPoint {
        node.map { AVAudio3DPoint(scenePoint: $0.position) } ?? .init(x: 0, y: 0, z: 0)
    }

    var angularOrientation: AVAudio3DAngularOrientation {
        AVAudio3DAngularOrientation(sceneRotation: node?.zRotation ?? 0)
    }
}
