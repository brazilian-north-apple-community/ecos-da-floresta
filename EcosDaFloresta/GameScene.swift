import GameplayKit
import SpriteKit

final class GameScene: SKScene {
    static let title = "Ecos da Floresta"

    private let spatialAudio = SpatialAudioSystem()
    private lazy var entityManager = EntityManager(root: self, systems: [
        GKComponentSystem(componentClass: MoveToTargetComponent.self),
        spatialAudio, // after movement, so audio hears this frame's positions
    ])
    private var player: GKEntity?

    override func didMove(to view: SKView) {
        anchorPoint = CGPoint(x: 0.5, y: 0.5)
        backgroundColor = SKColor(red: 0.05, green: 0.1, blue: 0.05, alpha: 1)

        SoundSourceDefinition.forestPOC
            .map { EntityFactory.makeSoundSource($0) }
            .forEach(entityManager.add)

        let player = EntityFactory.makeListener()
        entityManager.add(player)
        self.player = player

        let hint = NodeFactory.makeHint("toque para mover o ouvido")
        hint.position = CGPoint(x: 0, y: -(frame.height / 2) + 40)
        addChild(hint)

        spatialAudio.start()
    }

    override func update(_ currentTime: TimeInterval) {
        entityManager.update(atTime: currentTime)
    }

    // MARK: - Input

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let point = touches.first?.location(in: self) else { return }
        player?.component(ofType: MoveToTargetComponent.self)?.move(to: point)
        addChild(NodeFactory.makeTapPing(at: point))
    }
}
