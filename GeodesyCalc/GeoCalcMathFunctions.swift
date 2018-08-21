//
//  GeoCalcMathFunctions.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 19/08/2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit
import Foundation

public class GeoCalcMathFunctions {
    
    public func roundByGlobal(_ num: Double) -> Double {
        let roundBy:Double = 1000000 //потом заменить на глобальную переменную
        let num = Double(round(roundBy*num)/roundBy)
        return num
    }
    
    public func roundByLocal(_ num: Double, _ roundBy: Int) -> Double {
        let num = Double(round(Double(roundBy)*num)/Double(roundBy))
        return num
    }
    
    public func DegreeTMCalc(_ deg: Double, _ min: Double, _ sec: Double, _ tmfunc: Int) -> Double {
        //tmfunc это тригонометрические функции, а именно: sin - 0, cos - 1, tan - 2
        let dmc: Double = ((deg + (min/60) + (sec/3600)) * Double.pi / 180)
        if tmfunc == 0 {return sin(dmc)}
        if tmfunc == 1 {return cos(dmc)}
        if tmfunc == 2 {return tan(dmc)}
        else {return -0}
    }
    
    public func RumbaCalc(_ deg: Double, _ min: Double, _ sec: Double) -> (RumbaDeg: Double, RumbaDir: String) {
        if deg >= 0 && deg <= 90 {return (deg, "СВ")}
        if deg >= 90 && deg <= 180 {return (180 - deg, "ЮВ")}
        if deg >= 180 && deg <= 270 {return (deg - 180, "ЮЗ")}
        if deg >= 270 && deg <= 360 {return (360 - deg, "СЗ")}
        else {return (-0, "ошибка")}
        
        
        
        
        
        
    }
}
