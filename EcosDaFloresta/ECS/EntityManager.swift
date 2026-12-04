import GameplayKit
import SpriteKit

/// Anything that processes components of entities each frame.
/// `GKComponentSystem` conforms out of the box; custom systems (e.g. audio)
/// conform by implementing the same three methods.
protocol EntitySystem: AnyObject {
    func addComponent(foundIn entity: GKEntity)
    func removeComponent(foundIn entity: GKEntity)
    func update(deltaTime seconds: TimeInterval)
}

extension GKComponentSystem: EntitySystem {}

/// Owns the entities of a scene and routes their components to systems.
/// Reusable by any scene: create it with a root node and the ordered list
/// of systems, then call `add`, `remove` and `update(atTime:)`.
final class EntityManager {
    private(set) var entities: [GKEntity] = []
    private let systems: [EntitySystem]
    private weak var root: SKNode?
    private var lastUpdateTime: TimeInterval?

    /// Caps a single frame step so a hitch doesn't teleport entities.
    var maxDeltaTime: TimeInterval = 1.0 / 20

    /// - Parameter systems: updated in the given order every frame.
    init(root: SKNode, systems: [EntitySystem]) {
        self.root = root
        self.systems = systems
    }

    func add(_ entity: GKEntity) {
        entities.append(entity)
        if let node = entity.node, node.parent == nil {
            root?.addChild(node)
        }
        systems.forEach { $0.addComponent(foundIn: entity) }
    }

    func remove(_ entity: GKEntity) {
        systems.forEach { $0.removeComponent(foundIn: entity) }
        entity.node?.removeFromParent()
        entities.removeAll { $0 === entity }
    }

    func update(atTime currentTime: TimeInterval) {
        let dt = lastUpdateTime.map { min(currentTime - $0, maxDeltaTime) } ?? 0
        lastUpdateTime = currentTime
        systems.forEach { $0.update(deltaTime: dt) }
    }
}
