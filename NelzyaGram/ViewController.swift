//
//  ViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 02.08.25.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

class ViewController: UIViewController {
    
    func createUser() {
        Auth.auth().createUser(withEmail: "artem.saakyan.02@gmail.com", password: "qwerty123") { result, error in
            guard error == nil else { return }
            result?.user.sendEmailVerification()
//            print(1)
            print(result?.user.uid ?? "")
        }
    }
    
//    lazy var nameTextField: UITextField = UIView.createTextField(hint: "name")
//    lazy var emailTextField: UITextField = UITextField.createTextField1(hint: "email")
    
//    lazy var regButton: UIButton = {
//        return $0
//    }(CustomButton(title: "Something"))
    
    lazy var regBtn = {
        $0.setTitle("Register", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { _ in
        print(1)
    })))
    
    lazy var verticalStack: UIStackView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.axis = .vertical
        $0.spacing = 20
//        $0.addArrangedSubview(nameTextField)
//        $0.addArrangedSubview(emailTextField)
//        $0.addArrangedSubview(regBtn)
        return $0
    }(UIStackView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        view.backgroundColor = .black
        view.backgroundColor = .systemBackground
        view.addSubview(verticalStack)
        setupConstraints()
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            verticalStack.topAnchor.constraint(equalTo: view.topAnchor, constant: 200),
            verticalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            verticalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
    }


}



//extension UIView {
//    static func createTextField(hint: String) ->UITextField {
//        let textField = UITextField()
//        textField.translatesAutoresizingMaskIntoConstraints = false
//        textField.heightAnchor.constraint(equalToConstant: 50).isActive = true
//        textField.layer.cornerRadius = 20
//        textField.leftViewMode = .always
//        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 0))
//        textField.placeholder = hint
//        textField.backgroundColor = .gray
//        textField.textColor = .black
//        textField.font = .systemFont(ofSize: 16)
//        return textField
//    }
//}
//
//extension UITextField {
//    static func createTextField1(hint: String) ->UITextField {
//        let textField = UITextField()
//        textField.translatesAutoresizingMaskIntoConstraints = false
//        textField.heightAnchor.constraint(equalToConstant: 50).isActive = true
//        textField.layer.cornerRadius = 20
//        textField.leftViewMode = .always
//        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 0))
//        textField.placeholder = hint
//        textField.backgroundColor = .gray
//        textField.textColor = .black
//        textField.font = .systemFont(ofSize: 16)
//        return textField
//    }
//}


