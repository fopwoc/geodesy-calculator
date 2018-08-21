//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class GeoCalcBasic1: UIViewController, UITextFieldDelegate {
    
    let defaults = UserDefaults.standard
    let GeoCalc = GeoCalcMathFunctions()
    @IBOutlet weak var calcAnswer: UILabel!
    @IBOutlet weak var calcIndex: UISegmentedControl!
    
    @IBOutlet weak var calcFieldDeg: UITextField!
    @IBOutlet weak var calcFieldMin: UITextField!
    @IBOutlet weak var calcFieldSec: UITextField!
    
    
    @IBAction func calcClearFields(_ sender: Any) {
        calcFieldDeg.text = "00"
        calcFieldMin.text = "00"
        calcFieldSec.text = "00"
    }

    @IBAction func calcFieldsAction(_ sender: Any) {
        calcFieldDeg.delegate = self
        calcFieldMin.delegate = self
        calcFieldSec.delegate = self
        
        if !(calcFieldDeg.text?.isEmpty ?? true) {if Int(calcFieldDeg.text!)! >= 360 {calcFieldDeg.text = ""}}
        if !(calcFieldMin.text?.isEmpty ?? true) {if Int(calcFieldMin.text!)! >= 60 {calcFieldMin.text = ""}}
        if !(calcFieldSec.text?.isEmpty ?? true) {if Int(calcFieldSec.text!)! >= 60 {calcFieldSec.text = ""}}
            
        if !(calcFieldDeg.text?.isEmpty ?? true || calcFieldMin.text?.isEmpty ?? true || calcFieldSec.text?.isEmpty ?? true) {
            ItsTimeToCalc()
        }
    }

    @IBAction func calcCopy(_ sender: UIButton) {
            UIPasteboard.general.string = String((calcAnswer.text?.dropFirst(7))!)
            let alertController = UIAlertController(title: nil, message:
                "Скопировано!", preferredStyle: UIAlertController.Style.alert)
            alertController.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default,handler: nil))
            self.present(alertController, animated: true, completion: nil)
    }
    
    public func ItsTimeToCalc(){
            calcAnswer.text = "Ответ: \(GeoCalc.roundByGlobal(GeoCalc.DegreeTMCalc(Double(calcFieldDeg.text!)!, Double(calcFieldMin.text!)!,Double(calcFieldSec.text!)!, calcIndex.selectedSegmentIndex)))"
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
