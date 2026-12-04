import GameplayKit
import SpriteKit

extension GKEntity {
    /// The entity's scene node, which is the single source of truth for its
    /// position and rotation.
    var node: SKNode? {
        component(ofType: GKSKNodeComponent.self)?.node
    }
}

extension GKComponent {
    /// The scene node of the entity this component belongs to.
    var node: SKNode? {
        entity?.node
    }
}
