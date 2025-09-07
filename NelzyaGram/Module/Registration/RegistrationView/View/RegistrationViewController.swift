//
//  RegistrationViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 03.08.25.
//

import UIKit



protocol RegistrationViewProtcol: AnyObject, SwitchView {
    func switchVC(goTo: WindowCase)
}

class RegistrationViewController: UIViewController, RegistrationViewProtcol {
    
    var presetner: RegistrationPresenterProtocol!
    
    lazy var titleLabel = UILabel.createLabel(text: "Регистрация")
    
    lazy var nameTextField: UITextField = CustomTextField(hint: "name")
    lazy var emailTextField: UITextField = CustomTextField(hint: "email")
    lazy var passwordTextField: UITextField = CustomTextField(hint: "password", isSecureTextEntry: true)
    
    
    lazy var firstVStack = CustomStackView(views: [nameTextField, emailTextField, passwordTextField])
    
    
    lazy var regBtn = {
        $0.setTitle("Зарегистрироваться", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self else { return }
        guard let name = self.nameTextField.text, !name.isEmpty,
              let email = self.emailTextField.text, !email.isEmpty,
              let password = self.passwordTextField.text, !password.isEmpty else { return }
        presetner.registerNewUser(userData: UserLoginData(name: name, email: email, password: password))
    })))

    lazy var haveAccBtn = {
        $0.setTitle("Есть аккаунт?", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { _ in
        NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: WindowCase.Authorization])
    })))
    
    lazy var secondVStack = CustomStackView(views: [regBtn, haveAccBtn])
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        view.addSubview(titleLabel)
        view.addSubview(firstVStack)
        view.addSubview(secondVStack)
        setupConstraints()
    }
    
//    func switchVC(goTo: WindowCase) {
//        switch goTo {
//        case .Registration:
//            NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: goTo])
//        case .Authorization:
//            NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: goTo])
//        case .Post:
//            NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: goTo])
//        }
//    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            firstVStack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 130),
            firstVStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            firstVStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            secondVStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            secondVStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            secondVStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -80),
        ])
    }


}

