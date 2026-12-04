import AVFoundation
import CoreGraphics

// Scene ↔ audio coordinate mapping (top-down view):
//   scene (x, y)  ↔  audio (x, 0, -y)   — "screen up" is audio -z
//   zRotation (rad, CCW)  ↔  yaw (deg)  — yaw = -zRotation in degrees

extension AVAudio3DPoint {
    init(scenePoint p: CGPoint) {
        self.init(x: Float(p.x), y: 0, z: -Float(p.y))
    }

    func distance(to other: AVAudio3DPoint) -> Float {
        let dx = other.x - x, dy = other.y - y, dz = other.z - z
        return (dx * dx + dy * dy + dz * dz).squareRoot()
    }
}

extension AVAudio3DAngularOrientation {
    init(sceneRotation zRotation: CGFloat) {
        self.init(yaw: -Float(zRotation) * 180 / .pi, pitch: 0, roll: 0)
    }
}

extension CGPoint {
    func distance(to other: CGPoint) -> CGFloat {
        hypot(other.x - x, other.y - y)
    }
}

extension CGFloat {
    /// Wraps an angle to the range (-π, π].
    var wrappedAngle: CGFloat {
        var a = truncatingRemainder(dividingBy: 2 * .pi)
        if a > .pi { a -= 2 * .pi }
        if a <= -.pi { a += 2 * .pi }
        return a
    }
}
