import SpriteKit

class GameScene: SKScene {

    private var ball: SKShapeNode?

    override func didMove(to view: SKView) {
        // Set up the scene
        self.backgroundColor = .white

        // Create a ball
        self.ball = SKShapeNode(circleOfRadius: 20)
        if let ball = self.ball {
            ball.fillColor = .blue
            ball.position = CGPoint(x: self.frame.midX, y: self.frame.midY)

            // Add physics to the ball
            ball.physicsBody = SKPhysicsBody(circleOfRadius: 20)
            ball.physicsBody?.isDynamic = true
            ball.physicsBody?.affectedByGravity = true
            ball.physicsBody?.restitution = 0.5

            self.addChild(ball)
        }

        // Add a physics body to the scene to act as a container
        self.physicsBody = SKPhysicsBody(edgeLoopFrom: self.frame)
    }

    func swipe(velocity: CGPoint) {
        if let ball = self.ball {
            ball.physicsBody?.applyImpulse(CGVector(dx: velocity.x, dy: velocity.y))
        }
    }

    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
    }
}
