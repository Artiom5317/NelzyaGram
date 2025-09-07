//
//  CommentView.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import UIKit

protocol CommentViewProtocol: AnyObject {
    var commentTextField: UITextField { get set }
    var commentsTableView: UITableView { get set }
}

class CommentViewController: UIViewController, CommentViewProtocol {
    var presenter: CommentPresenterProtocol!
    
    lazy var commentTextField: UITextField = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.heightAnchor.constraint(equalToConstant: 52).isActive = true
        $0.textColor = .labelColour
        $0.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 30, height: 0))
        $0.leftViewMode = .always
        $0.placeholder = "Поставьте комментарий"
        $0.layer.cornerRadius = 23
        $0.layer.borderWidth = 1.5
        $0.layer.borderColor = UIColor(named: "borderColor")?.cgColor
        $0.delegate = self
        return $0
    }(UITextField())
    
    lazy var commentsTableView: UITableView = {
        $0.register(CommentCell.self, forCellReuseIdentifier: CommentCell.identifier)
        $0.dataSource = self
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.backgroundColor = .commentsBG
        $0.separatorStyle = .none
        return $0
    }(UITableView(frame: .zero, style: .plain))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .commentsBG
//        view.backgroundColor = . white
        print(presenter.postID)
        view.addSubview(commentTextField)
        view.addSubview(commentsTableView)
        presenter.getCommentsData(postID: presenter.postID)
        setupConstaints()
    }
    
    func setupConstaints() {
        NSLayoutConstraint.activate([
            commentTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            commentTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),
            commentTextField.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            
            commentsTableView.topAnchor.constraint(equalTo: view.topAnchor, constant: 10),
            commentsTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            commentsTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            commentsTableView.bottomAnchor.constraint(equalTo: commentTextField.topAnchor, constant: -20),
            
        ])
    }
  // MARK: ЭТОТ КОД НУЖНО РАЗОБРАТЬСЯ
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        if traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            commentTextField.layer.borderColor = UIColor(named: "borderColor")?.cgColor
        }
    }
}


extension CommentViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.presenter.setupComement(commentText: textField.text ?? "")
        DispatchQueue.main.async {
            textField.text = ""
            self.commentsTableView.reloadData()
        }
        
        return true
    }
}


extension CommentViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter.comments.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CommentCell.identifier, for: indexPath) as! CommentCell
        let commentData = presenter.comments[indexPath.row]
        cell.setupCell(with: commentData)
        cell.selectionStyle = .none
        return cell
    }
    
    
}

