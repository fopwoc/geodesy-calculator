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
    
    public func fromDegToRad(_ deg: Double, _ min: Double, _ sec: Double) -> Double {
        let rad = ((deg + (min/60) + (sec/3600)) * Double.pi / 180)
        return rad
    }
    
    public func fromRadToDeg(_ num: Double) -> (deg: Int, min: Int, sec: Int) {
        let deg: Int = Int(floor(num * 180 / Double.pi))
        let min: Int = Int(floor(((num * 180 / Double.pi) - floor(num * 180 / Double.pi))*60))
        let sec: Int = Int(round(((((num * 180 / Double.pi) - floor(num * 180 / Double.pi))*60) - floor(((num * 180 / Double.pi) - floor(num * 180 / Double.pi))*60))*60))
        return (deg, min, sec)
    }
    
    public func DegreeTMCalc(_ deg: Double, _ min: Double, _ sec: Double, _ tmfunc: Int) -> Double {
        //tmfunc это тригонометрические функции, а именно: sin - 0, cos - 1, tan - 2
        let rad: Double = ((deg + (min/60) + (sec/3600)) * Double.pi / 180)
        if tmfunc == 0 {return sin(rad)}
        if tmfunc == 1 {return cos(rad)}
        if tmfunc == 2 {return tan(rad)}
        else {return -0}
    }
    
    public func RumbaCalc(_ deg: Double, _ min: Double, _ sec: Double) -> (RumbaDeg: Int, RumbaDir: String) {
        if deg == 0 {return (Int(deg), "С")}
        if deg > 0 && deg < 90 {return (Int(deg), "СВ")}
        if deg == 90 {return (Int(deg), "В")}
        if deg > 90 && deg < 180 {return (Int(180 - deg), "ЮВ")}
        if deg == 180 {return (Int(deg), "Ю")}
        if deg > 180 && deg < 270 {return (Int(deg - 180), "ЮЗ")}
        if deg == 270 {return (Int(deg), "З")}
        if deg > 270 && deg < 360 {return (Int(360 - deg), "СЗ")}
        else {return (-0, "ошибка")}
    }
    
    

}

