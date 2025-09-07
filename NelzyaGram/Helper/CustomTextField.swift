//
//  CustomTextField.swift
//  NelzyaGram
//
//  Created by Artiom on 02.08.25.
//

import UIKit


class CustomTextField: UITextField {
    
    init(hint: String, isSecureTextEntry: Bool = false) {
        super.init(frame: .zero)
        self.translatesAutoresizingMaskIntoConstraints = false
        self.heightAnchor.constraint(equalToConstant: 50).isActive = true
        self.layer.cornerRadius = 20
        self.leftViewMode = .always
        self.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 0))
        self.placeholder = hint
        self.backgroundColor = .customWhite
        self.textColor = .black
        self.font = .systemFont(ofSize: 16)
        //hide password
        self.isSecureTextEntry = isSecureTextEntry
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}



extension UITextField {
    static func createTextField3(hint: String) ->UITextField {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 50).isActive = true
        textField.layer.cornerRadius = 20
        textField.leftViewMode = .always
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 0))
        textField.placeholder = hint
        textField.backgroundColor = .gray
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 16)
        return textField
    }
}

