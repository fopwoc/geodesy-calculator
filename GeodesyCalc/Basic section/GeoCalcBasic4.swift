//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class GeoCalcBasic4: UIViewController, UITextFieldDelegate {
    
    //let defaults = UserDefaults.standard
    let GeoCalc = GeoCalcMathFunctions()
    @IBOutlet weak var calcAnswer: UILabel!
    
    @IBOutlet weak var calcFieldRad: UITextField!
    
    @IBAction func calcClearFields(_ sender: Any) {
        calcFieldRad.text = "00"
        calcAnswer.text = "Ответ: 0° 0′ 0″"
    }
    
    @IBAction func calcCopy(_ sender: UIButton) {
        UIPasteboard.general.string = String((calcAnswer.text?.dropFirst(7))!)
        let alertController = UIAlertController(title: nil, message:
            "Скопировано!", preferredStyle: UIAlertController.Style.alert)
        alertController.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default,handler: nil))
        self.present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func calcFieldsAction(_ sender: Any) {
        calcFieldRad.delegate = self
        
        if !(calcFieldRad.text?.isEmpty ?? true || calcFieldRad.text == ".") {ItsTimeToCalc()}
    }
    
    public func ItsTimeToCalc(){
        let fromRadToDeg = GeoCalc.fromRadToDeg(Double(calcFieldRad.text!)!)
        calcAnswer.text = "Ответ: \(fromRadToDeg.deg)° \(fromRadToDeg.min)′ \(fromRadToDeg.sec)″"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        ItsTimeToCalc()
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let allowedCharacters = CharacterSet(charactersIn:"0123456789.")
        let characterSet = CharacterSet(charactersIn: string)
        let dotsCount = textField.text!.components(separatedBy: ".").count - 1
        if dotsCount > 0 && (string == "." || string == ",") {return false}
        if string == "," {textField.text! += "."; return false}
        return allowedCharacters.isSuperset(of: characterSet)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}
