//
//  ChangeUserDataViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import UIKit

class ChangeUserDataViewController: UIViewController {
    
    lazy var userNameTextField: UITextField = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.text = UserDefaults.standard.string(forKey: .userName)
        $0.placeholder = "Имя пользователя"
        $0.backgroundColor = .gray
        $0.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return $0
    }(UITextField())

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .backgroundApp
        view.addSubview(userNameTextField)
        setupConsts()
    }
    
    func setupConsts() {
        NSLayoutConstraint.activate([
            userNameTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            userNameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            userNameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
    }
    

}
