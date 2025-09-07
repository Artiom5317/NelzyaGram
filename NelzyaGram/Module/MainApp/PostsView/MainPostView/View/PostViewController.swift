//
//  PostViewController.swift
//  NelzyaGram
//
//  Created by Artiom on 05.08.25.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore


protocol PostViewProtocol: AnyObject, SwitchView {
    var postTablView: UITableView { get set }
}

class PostViewController: UIViewController, PostViewProtocol {
    var presenter: PostPresenterProtocol!
    
    lazy var exitBtn: UIButton = {
        $0.setTitle("Выйти", for: .normal)
        return $0
    }(CustomButton(bg: .black, primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        presenter.signOut()
    })))
    
    lazy var myBtn: UIButton = {
        $0.frame = CGRect(x: view.frame.maxX - 120, y: view.frame.maxY - 320, width: 70, height: 70)
        $0.layer.cornerRadius = 20
        $0.clipsToBounds = true
        $0.setImage(UIImage(systemName: "plus"), for: .normal)
        $0.tintColor = .white
        $0.backgroundColor = .black
        return $0
    }(UIButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        self.presenter.getPostData()
    })))
    
    lazy var postTablView: UITableView = {
        $0.register(PostCellView.self, forCellReuseIdentifier: PostCellView.identifier)
        $0.dataSource = self
        return $0
    }(UITableView(frame: view.frame, style: .plain))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupVerxhnyuChast()
//        view.backgroundColor = .customWhite
        view.backgroundColor = .backgroundApp
//        view.addSubview(exitBtn)
//        view.addSubview(myBtn)
        view.addSubview(postTablView)
//        presenter.getPostData()
 
//        setupConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        presenter.getPostData()
    }
    
    func setupVerxhnyuChast() {
        navigationItem.title = "Пост"
        let rightBtn = UIButton()
        rightBtn.setImage(UIImage(systemName: "ellipsis.circle"), for: .normal)
        rightBtn.tintColor = .white
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: rightBtn)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            exitBtn.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),
            exitBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
            exitBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),
        ])
    }

}


extension PostViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter.posts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PostCellView.identifier, for: indexPath) as! PostCellView
        let postData = presenter.posts[indexPath.row]
        let userUID: String = Auth.auth().currentUser?.uid ?? ""
        
        cell.configurateCell(with: postData)
        
        if checkIfUserLikePost(uid: userUID, currentPost: postData) {
            cell.heartButton.setImage(UIImage(systemName: "heart.fill"), for: .normal)
            cell.heartButton.tintColor = .red
        } else {
            cell.heartButton.setImage(UIImage(systemName: "heart"), for: .normal)
            cell.heartButton.tintColor = .labelColour
            cell.tapLiked = {
                Firestore.firestore()
                    .collection("posts")
                    .document(postData.postID)
                    .updateData([
                        "likes": FieldValue.arrayUnion([userUID]),
                        "likesCount" : FieldValue.increment(Int64(1))
                    ])
            }
        }
        
        cell.tapLiked = { [weak self] in
            guard let self = self else { return }
            if self.checkIfUserLikePost(uid: userUID, currentPost: postData) == true {
                Firestore.firestore()
                    .collection("posts")
                    .document(postData.postID)
                    .updateData([
                        "likes": FieldValue.arrayRemove([userUID]),
                        "likesCount": FieldValue.increment(Int64(-1)) // -1
                    ])
            } else {
                Firestore.firestore()
                    .collection("posts")
                    .document(postData.postID)
                    .updateData([
                        "likes": FieldValue.arrayUnion([userUID]),
                        "likesCount" : FieldValue.increment(Int64(1))
                    ])
            }
            self.presenter.getPostData()
        }
        
        cell.tappedComment = { [weak self] in
            guard let self = self else { return }
            let sheetVC = Assembly.createCommentView(postID: postData.postID)
            sheetVC.modalPresentationStyle = .pageSheet
            
            if let sheet = sheetVC.sheetPresentationController {
                sheet.detents = [.medium(), .large()]
                sheet.prefersGrabberVisible = true
                sheet.preferredCornerRadius = 20
            }
            self.present(sheetVC, animated: true)
        }
        return cell
    }
    
    
    func checkIfUserLikePost(uid: String, currentPost: Post) -> Bool {
        if currentPost.likesArray.contains(uid) {
            return true
        }
        return false
    }
    
    
}
