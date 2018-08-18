//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class AboutPage: UIViewController {
    
    
    @IBOutlet weak var calcVersion: UILabel!
    @IBOutlet weak var calcBuild: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addTapGestureToHideKeyboard()
        
        calcVersion.text = "Version: \(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString")  as! String)"
        calcBuild.text = "Build: \(Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as! String)"
        
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    func addTapGestureToHideKeyboard() {
        let tapGesture = UITapGestureRecognizer(target: view, action: #selector(view.endEditing))
        view.addGestureRecognizer(tapGesture)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}

