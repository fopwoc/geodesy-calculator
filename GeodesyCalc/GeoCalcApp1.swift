//
//  ViewController.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 27.07.2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

class GeoCalcApp1: UIViewController {
    
    let defaults = UserDefaults.standard
    let roundNum:Double = 1000000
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

    @IBAction func calcFieldsAction(_ sender: Any) {ItsTimeToCalc()}

    @IBAction func calcCopy(_ sender: UIButton) {
            UIPasteboard.general.string = String((calcAnswer.text?.dropFirst(7))!)
            let alertController = UIAlertController(title: nil, message:
                "Скопировано!", preferredStyle: UIAlertController.Style.alert)
            alertController.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default,handler: nil))
            self.present(alertController, animated: true, completion: nil)
    }
    
    public func DegreeTMCalc(_ deg: Double, _ min: Double, _ sec: Double, _ tmfunc: Int) -> Double {
        //tmfunc это тригонометрические функции, а именно: sin - 0, cos - 1, tan - 2
        let dmc: Double = ((deg + (min/60) + (sec/3600)) * Double.pi / 180)
        if tmfunc == 0 {return sin(dmc)}
        if tmfunc == 1 {return cos(dmc)}
        if tmfunc == 2 {return tan(dmc)}
        else {return -0}
    }
    
    public func ItsTimeToCalc(){
        let resultcalc:Double = DegreeTMCalc((calcFieldDeg.text! as NSString).doubleValue, (calcFieldMin.text! as NSString).doubleValue, (calcFieldSec.text! as NSString).doubleValue, calcIndex.selectedSegmentIndex)
        calcAnswer.text = "Ответ: \(Double(round(roundNum*resultcalc)/roundNum))"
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

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}
