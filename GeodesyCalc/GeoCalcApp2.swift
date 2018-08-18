//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class GeoCalcApp2: UIViewController {
    
    
    @IBOutlet weak var lableText: UILabel!
    @IBOutlet weak var testField: UITextField!
    
    @IBAction func pressButton(_ sender: UIButton) {
        lableText.text = testField.text
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addTapGestureToHideKeyboard()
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

