	//
//  HideKeyboardExtention.swift
//  GeodesyCalc
//
//  Created by Илья Добряков on 23/08/2018.
//  Copyright © 2018 Илья Добряков. All rights reserved.
//

import UIKit

final public class InputManager: NSObject {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let allowedCharacters = CharacterSet(charactersIn:"0123456789")
        let characterSet = CharacterSet(charactersIn: string)
        return allowedCharacters.isSuperset(of: characterSet)
    }
}
