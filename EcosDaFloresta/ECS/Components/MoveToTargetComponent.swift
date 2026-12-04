import GameplayKit
import SpriteKit

/// Point-and-click movement: walks the entity's node toward a target at a
/// constant speed, optionally turning to face the direction of travel.
/// Requires a `GKSKNodeComponent` on the same entity.
final class MoveToTargetComponent: GKComponent {
    /// points per second
    var speed: CGFloat
    /// radians per second
    var turnSpeed: CGFloat
    var facesMovementDirection: Bool
    /// Called once when the node reaches the current target.
    var onArrive: (() -> Void)?

    private(set) var target: CGPoint?
    var isMoving: Bool { target != nil }

    init(speed: CGFloat = 140, turnSpeed: CGFloat = .pi * 3, facesMovementDirection: Bool = true) {
        self.speed = speed
        self.turnSpeed = turnSpeed
        self.facesMovementDirection = facesMovementDirection
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) not supported")
    }

    func move(to point: CGPoint) {
        target = point
    }

    func stop() {
        target = nil
    }

    override func update(deltaTime seconds: TimeInterval) {
        guard let target, let node else { return }

        let step = speed * CGFloat(seconds)
        let distance = node.position.distance(to: target)

        guard distance > max(step, 0.5) else {
            node.position = target
            self.target = nil
            onArrive?()
            return
        }

        let dx = target.x - node.position.x
        let dy = target.y - node.position.y
        node.position.x += dx / distance * step
        node.position.y += dy / distance * step

        if facesMovementDirection {
            turn(node, toward: atan2(dy, dx) - .pi / 2, deltaTime: seconds)
        }
    }

    // Node art points "up" (+y) at zRotation 0, hence the -π/2 above.
    private func turn(_ node: SKNode, toward angle: CGFloat, deltaTime seconds: TimeInterval) {
        let delta = (angle - node.zRotation).wrappedAngle
        let maxTurn = turnSpeed * CGFloat(seconds)
        node.zRotation = (node.zRotation + min(max(delta, -maxTurn), maxTurn)).wrappedAngle
    }
}
