import Cocoa
import SpriteKit

class GameViewController: NSViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        if let view = self.view as! SKView? {
            // Create the scene programmatically
            let scene = GameScene(size: view.bounds.size)
            scene.scaleMode = .aspectFill

            // Present the scene
            view.presentScene(scene)

            // Add a gesture recognizer
            let panGesture = NSPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
            view.addGestureRecognizer(panGesture)

            view.ignoresSiblingOrder = true

            view.showsFPS = true
            view.showsNodeCount = true
        }
    }

    @objc func handlePan(_ gesture: NSPanGestureRecognizer) {
        if let scene = (self.view as? SKView)?.scene as? GameScene {
            if gesture.state == .ended {
                let velocity = gesture.velocity(in: self.view)
                scene.swipe(velocity: velocity)
            }
        }
    }
}
