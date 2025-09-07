//
//  CreatePostViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 09.08.25.
//
import UIKit



protocol CreatePostViewProtocol: AnyObject {
    func closeSheet()
}

class CreatePostViewController: UIViewController, CreatePostViewProtocol {
    var presenter: CreatePostPresenterProtocol!
    
    lazy var postTextField: UITextField = CustomTextField(hint: "What's on your mind?")
    lazy var closeBtn: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.setImage(UIImage(systemName: "xmark"), for: .normal)
        $0.tintColor = .black
        $0.backgroundColor = .customWhite
        $0.layer.cornerRadius = 25
        $0.widthAnchor.constraint(equalToConstant: 50).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return $0
    }(UIButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        self.dismiss(animated: true, completion: nil)
    })))
    
    
    lazy var createPostBtn: UIButton = {
        $0.setTitle("Создать Пост", for: .normal)
        return $0
    }(CustomButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        guard let text = self.postTextField.text, !text.isEmpty,
              let imgData = presenter.postImageData else {
            return
        }
        presenter.createNewPost(postText: text, imageData: imgData)
//        self.dismiss(animated: true, completion: nil)
    })))
    
    func closeSheet() {
        self.dismiss(animated: true)
    }

    lazy var postImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.layer.cornerRadius = 10
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        return $0
    }(UIImageView())

    
    
    lazy var picker: UIImagePickerController = {
        $0.sourceType = .photoLibrary
        $0.mediaTypes = ["public.image"]
        $0.delegate = self
        $0.allowsEditing = true
        return $0
    }(UIImagePickerController())
    
    lazy var addPhotoBtn: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        $0.setTitle("Добавить Фото", for: .normal)
        $0.backgroundColor = .green
        return $0
    }(UIButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        self.present(self.picker, animated: true)
    })))
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        view.addSubview(postTextField)
        view.addSubview(closeBtn)
        view.addSubview(createPostBtn)
        view.addSubview(postImage)
        view.addSubview(addPhotoBtn)
        setupConstraints()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            closeBtn.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            closeBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
            postTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            postTextField.trailingAnchor.constraint(equalTo: closeBtn.leadingAnchor, constant: -10),
            postTextField.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            
            addPhotoBtn.topAnchor.constraint(equalTo: postTextField.bottomAnchor, constant: 10),
            addPhotoBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            addPhotoBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            addPhotoBtn.heightAnchor.constraint(equalToConstant: 40),
        
            
            postImage.topAnchor.constraint(equalTo: addPhotoBtn.bottomAnchor, constant: 20),
            postImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            postImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant:-30),
            postImage.bottomAnchor.constraint(equalTo: createPostBtn.topAnchor, constant: -20),

            
            createPostBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            createPostBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            createPostBtn.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            
            
        ])
    }
}


extension CreatePostViewController: UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let image = info[.editedImage] as? UIImage {
            let imageData = image.jpegData(compressionQuality: 0.8)
            presenter.postImageData = imageData
            self.postImage.image = image
            print(self.presenter.postImageData)
        }
        self.dismiss(animated: true)
    }
}
