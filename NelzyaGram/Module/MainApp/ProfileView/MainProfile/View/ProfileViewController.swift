//
//  ProfileViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 08.08.25.
//

import UIKit

protocol ProfileViewProtocol: AnyObject, SwitchView {
    var nameLabel: UILabel { get set }
}

class ProfileViewController: UIViewController, ProfileViewProtocol {
    var presenter: ProfilePresenterProtocol!
    
    
    lazy var profileImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleToFill
        $0.clipsToBounds = true
        $0.image = .nick
        $0.widthAnchor.constraint(equalToConstant: 80).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 80).isActive = true
        $0.layer.cornerRadius = 40
        return $0
    }(UIImageView())
    
    lazy var nameLabel: UILabel = .createLabel(font: .systemFont(ofSize: 17, weight: .bold))
    
    lazy var changeUserData: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.setTitle("Изменить", for: .normal)
        $0.backgroundColor = .systemGray6
        $0.setTitleColor(.labelColour, for: .normal)
        $0.titleLabel?.textAlignment = .center
        $0.heightAnchor.constraint(equalToConstant: 35).isActive = true
        return $0
    }(UIButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        self.navigationController?.pushViewController(ChangeUserDataViewController(), animated: true)
    })))
    
    lazy var exitBtn: UIButton = {
        $0.setTitle("Выйти", for: .normal)
        return $0
    }(CustomButton(bg: .black, primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        presenter.signOut()
    })))
    
    lazy var createPostBtn: UIButton = {
        $0.widthAnchor.constraint(equalToConstant: 50).isActive = true
        $0.setImage(UIImage(systemName: "plus"), for: .normal)
        $0.tintColor = .white
        return $0
    }(CustomButton(bg: .green, cornerRadius: 25, primaryAction: UIAction(handler: { _ in
        let shetVC = Assembly.createCreatePostView()
        shetVC.modalPresentationStyle = .pageSheet
        
        if let shet = shetVC.sheetPresentationController {
            shet.detents = [.large()]
            shet.prefersGrabberVisible = true
            shet.preferredCornerRadius = 10
        }
        self.present(shetVC, animated: true)
    })))
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        view.addSubview(profileImage)
        view.addSubview(nameLabel)
        view.addSubview(createPostBtn)
        view.addSubview(exitBtn)
        view.addSubview(changeUserData)
        presenter.getData()
        setupConstraint()
    }
    
    func setupConstraint() {
        NSLayoutConstraint.activate([
            profileImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            profileImage.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: profileImage.trailingAnchor, constant: 20),
            nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            
            createPostBtn.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -100),
            createPostBtn.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            exitBtn.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),
            exitBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
            exitBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),
            
            changeUserData.topAnchor.constraint(equalTo: profileImage.bottomAnchor, constant: 10),
            changeUserData.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            changeUserData.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -200),
        ])
    }
}



