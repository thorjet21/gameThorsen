//
//  GameScene.swift
//  gameThorsen
//
//  Created by NIKLAS THORSEN on 1/14/26.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    
    var kane: SKSpriteNode!
    var wall: SKSpriteNode!
    var pointWall: SKSpriteNode!
    var scoreLabel: SKLabelNode!
    let cam = SKCameraNode()
    var move = false
    var point = 0
    
    //gets called once as thescene loads
    override func didMove(to view: SKView) {
        kane = self.childNode(withName: "kane") as? SKSpriteNode
        wall = self.childNode(withName: "wall") as? SKSpriteNode
        scoreLabel = self.childNode(withName: "scoreLabel") as? SKLabelNode
        pointWall = self.childNode(withName: "pointWall") as? SKSpriteNode
        pointWall.alpha = 0.0
        self.camera = cam
        
        physicsWorld.contactDelegate = self
    }
    
    // get called every FPS
    override func update(_ currentTime: TimeInterval) {
        //cam.position = ball.position
        cam.position.x = kane.position.x + 200
        scoreLabel.position.x = kane.position.x + 400
        if move{
            kane.physicsBody?.velocity.dx = 400
            kane.physicsBody?.pinned = false
        }
    }
    func didBegin(_ contact: SKPhysicsContact) {
        print("Hit")
        if contact.bodyA.node?.name == "wall" && contact.bodyB.node?.name == "kane"{
            print("you have hit a wall")
            var dead = SKAction.move(to: CGPoint(x: -127.895, y: 128.17), duration: 0)
            kane.run(dead)
            move = false
            kane.physicsBody?.velocity.dx = 0
            kane.physicsBody?.pinned = true
            point = 0
            scoreLabel.text = "\(point)"
            
            
        }
        if contact.bodyB.node?.name == "wall" && contact.bodyA.node?.name == "kane"{
            print("you have hit a wall")
            var dead = SKAction.move(to: CGPoint(x: -127.895, y: 128.17), duration: 0)
            kane.run(dead)
            move = false
            kane.physicsBody?.velocity.dx = 0
            kane.physicsBody?.pinned = true
            point = 0
            scoreLabel.text = "\(point)"
        }
        if contact.bodyA.node?.name == "pointWall" && contact.bodyB.node?.name == "kane"{
            print("you got a point")
            point += 1
            scoreLabel.text = "\(point)"
            
        }
        if contact.bodyB.node?.name == "pointWall" && contact.bodyA.node?.name == "kane"{
            print("you got a point")
            point += 1
            scoreLabel.text = "\(point)"
            print("test")
        }
    }
}
