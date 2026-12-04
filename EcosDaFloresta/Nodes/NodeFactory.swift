import SpriteKit

/// Reusable SpriteKit visuals. Pure rendering — no game logic.
enum NodeFactory {
    /// Arrow pointing "up" (+y) at zRotation 0.
    static func makeArrow(color: SKColor = .white) -> SKShapeNode {
        let path = CGMutablePath()
        path.move(to: CGPoint(x: 0, y: 22))
        path.addLine(to: CGPoint(x: -11, y: -11))
        path.addLine(to: CGPoint(x: 0, y: -5))
        path.addLine(to: CGPoint(x: 11, y: -11))
        path.closeSubpath()
        let shape = SKShapeNode(path: path)
        shape.fillColor = color
        shape.strokeColor = .clear
        return shape
    }

    static func makeSoundMarker(color: SKColor, label: String) -> SKNode {
        let container = SKNode()

        let dot = SKShapeNode(circleOfRadius: 12)
        dot.fillColor = color
        dot.strokeColor = .white
        dot.lineWidth = 1.5
        container.addChild(dot)

        let nameLabel = SKLabelNode(text: label)
        nameLabel.fontSize = 11
        nameLabel.fontColor = color
        nameLabel.position = CGPoint(x: 0, y: -22)
        container.addChild(nameLabel)

        return container
    }

    /// One-shot ring that expands and fades out, removing itself.
    static func makeTapPing(at position: CGPoint, color: SKColor = .white) -> SKNode {
        let ring = SKShapeNode(circleOfRadius: 10)
        ring.strokeColor = color
        ring.lineWidth = 1.5
        ring.fillColor = .clear
        ring.position = position
        ring.setScale(0.4)
        ring.run(.sequence([
            .group([.scale(to: 1.4, duration: 0.35), .fadeOut(withDuration: 0.35)]),
            .removeFromParent(),
        ]))
        return ring
    }

    static func makeHint(_ text: String) -> SKLabelNode {
        let label = SKLabelNode(text: text)
        label.fontSize = 13
        label.fontColor = .lightGray
        return label
    }
}
