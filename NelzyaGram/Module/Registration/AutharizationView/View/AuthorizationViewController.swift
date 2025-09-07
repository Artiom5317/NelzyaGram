//
//  AuthorizationViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import UIKit


protocol AuthorizationViewProtocol: AnyObject, SwitchView {
    
}

class AuthorizationViewController: UIViewController, AuthorizationViewProtocol {
    var presenter: AuthorizationPresenterProtocol!
    
    lazy var titleLabel = UILabel.createLabel(text: "Авторизация")
    
    lazy var emailTF = CustomTextField(hint: "email")
    lazy var passwordTF = CustomTextField(hint: "password", isSecureTextEntry: true)
    lazy var firstVStack = CustomStackView(views: [emailTF, passwordTF])
    
    
    
    lazy var authBtn = {
        $0.setTitle("Войти", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        presenter.signin(userData: UserLoginData(email: self.emailTF.text ?? "", password: self.passwordTF.text ?? ""))
    })))

    lazy var createAccountBtn = {
        $0.setTitle("Нет Аккаунта?", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { _ in
        NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: WindowCase.Registration])
    })))
    
    lazy var secondVStack = CustomStackView(views: [authBtn, createAccountBtn])
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        view.addSubviews(titleLabel, firstVStack, secondVStack)
        setupConstraints()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(closeKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func closeKeyboard() {
        view.endEditing(true)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            firstVStack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 130),
            firstVStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            firstVStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            secondVStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            secondVStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            secondVStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -80)
            
        ])
    }
    

}
