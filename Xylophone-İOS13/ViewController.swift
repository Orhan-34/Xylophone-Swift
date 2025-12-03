//
//  ViewController.swift
//  Xylophone
//
//  Created by Orhan Ozcelik on 4.12.2025.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

extension UIImage {

    func alpha(_ value:CGFloat) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        draw(at: CGPoint.zero, blendMode: .normal, alpha: value)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return newImage!
    }
}

class ViewController: UIViewController {

    
    var player: AVAudioPlayer!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    @IBAction func keyPressed(_ sender: UIButton) {
        print("Start")
        let seconds = 0.2
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds) {
           print("End")
        }
        //print(sender.titleLabel?.text)
        let image = UIImage(named: "imageWithAlpha")
        let imageView = UIImageView(image: image)
        imageView.alpha = 0.5
        
        sender.setBackgroundImage(image, for: .normal)
        
        playSound(currentTitle: sender.currentTitle!)
        
    }
    
    func playSound(currentTitle: String) {
        let url = Bundle.main.url(forResource: currentTitle, withExtension: "wav")
        player = try! AVAudioPlayer(contentsOf: url!)
        player.play()
        
    }
    
}
