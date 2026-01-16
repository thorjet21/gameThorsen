//
//  GameViewController.swift
//  GameNotesThorsen
//
//  Created by NIKLAS THORSEN on 1/7/26.
//

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: UIViewController {

    var scene2 : GameScene?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let value = UIInterfaceOrientation.portrait.rawValue
        UIDevice.current.setValue(value, forKey: "orientation")
        
        if let view = self.view as! SKView? {
            // Load the SKScene from 'GameScene.sks'
            if let scene = SKScene(fileNamed: "GameScene") {
                // Set the scale mode to scale to fit the window
                scene.scaleMode = .aspectFill
                
                scene2 = scene as? GameScene
                // Present the scene
                view.presentScene(scene)
            }
            
            view.ignoresSiblingOrder = true
            
            view.showsFPS = true
            view.showsNodeCount = true
        }
    }


    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    @IBAction func jump(_ sender: UIButton) {
        print("jump")
        scene2?.kane.physicsBody?.velocity.dy = 500
        scene2?.move = true
    }
    
    
}
