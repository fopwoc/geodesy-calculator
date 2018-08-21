//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class GeoCalcBasic2: UIViewController, UITextFieldDelegate {
    
    
    @IBOutlet weak var lableText: UILabel!
    @IBOutlet weak var testField: UITextField!
    
    @IBAction func pressButton(_ sender: UIButton) {
        lableText.text = testField.text
    }
    
    public func ItsTimeToCalc(){

    }
    override func viewDidLoad() {
        super.viewDidLoad()
        addTapGestureToHideKeyboard()
        ItsTimeToCalc()
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    func addTapGestureToHideKeyboard() {
        let tapGesture = UITapGestureRecognizer(target: view, action: #selector(view.endEditing))
        view.addGestureRecognizer(tapGesture)
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let allowedCharacters = CharacterSet(charactersIn:"0123456789")
        let characterSet = CharacterSet(charactersIn: string)
        return allowedCharacters.isSuperset(of: characterSet)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}

