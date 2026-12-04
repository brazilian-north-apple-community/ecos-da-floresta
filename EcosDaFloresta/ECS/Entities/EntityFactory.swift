import GameplayKit
import SpriteKit

/// Builds the game's entities by composing components.
/// Scenes ask for entities here instead of assembling components themselves.
enum EntityFactory {
    /// The player's "ear": moves with point-and-click and hears the world.
    static func makeListener(at position: CGPoint = .zero) -> GKEntity {
        let node = NodeFactory.makeArrow()
        node.position = position
        node.zPosition = 10

        let entity = GKEntity()
        entity.addComponent(GKSKNodeComponent(node: node))
        entity.addComponent(ListenerComponent())
        entity.addComponent(MoveToTargetComponent())
        return entity
    }

    /// A positional sound in the world, with an optional visual marker.
    static func makeSoundSource(_ definition: SoundSourceDefinition, showsMarker: Bool = true) -> GKEntity {
        let node = showsMarker
            ? NodeFactory.makeSoundMarker(color: definition.color, label: definition.label)
            : SKNode()
        node.position = definition.position

        let entity = GKEntity()
        entity.addComponent(GKSKNodeComponent(node: node))
        entity.addComponent(AudioSourceComponent(
            fileName: definition.fileName,
            loops: definition.loops,
            referenceDistance: definition.referenceDistance
        ))
        return entity
    }
}
