//
//  PostCell.swift
//  NelzyaGram
//
//  Created by Artiom on 13.08.25.
//

import UIKit
import SDWebImage


class PostCellView: UITableViewCell {
    static let identifier: String = "postCell"
    
    var tapLiked: (() -> Void)?
    var tappedComment: (() -> Void)?
    
    lazy var profileImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.widthAnchor.constraint(equalToConstant: 35).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 35).isActive = true
        $0.layer.cornerRadius = 17.5
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        return $0
    }(UIImageView())
    lazy var postImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.heightAnchor.constraint(equalToConstant: 300).isActive = true
        return $0
    }(UIImageView())
    lazy var topUsernameLabel: UILabel = UILabel.postLabel(font: .systemFont(ofSize: 15, weight: .bold))
    lazy var heartButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.widthAnchor.constraint(equalToConstant: 30).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 30).isActive = true

        return $0
    }(UIButton(primaryAction: likedAction))
    lazy var likedAction: UIAction = UIAction { [weak self] _ in
        guard let self = self else { return }
        self.tapLiked?()
    }
    lazy var likesCount: UILabel = UILabel.postLabel(font: .systemFont(ofSize: 15, weight: .bold))
    lazy var bottomUsernameLabel: UILabel = UILabel.postLabel(font: .systemFont(ofSize: 15, weight: .bold))
    lazy var postText: UILabel = UILabel.postLabel(font: .systemFont(ofSize: 15, weight: .regular))
    
    lazy var openCommentsButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.setImage(UIImage(systemName: "bubble.right"), for: .normal)
        $0.widthAnchor.constraint(equalToConstant: 30).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 30).isActive = true
        $0.tintColor = .white
        return $0
    }(UIButton(primaryAction: UIAction(handler: { [weak self] _ in
        guard let self = self else { return }
        self.tappedComment?()
    })))
    lazy var customUIView: UIView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.backgroundColor = .backgroundApp
        $0.addSubview(profileImage)
        $0.addSubview(postImage)
        $0.addSubview(topUsernameLabel)
        $0.addSubview(heartButton)
        $0.addSubview(likesCount)
        $0.addSubview(bottomUsernameLabel)
        $0.addSubview(postText)
        $0.addSubview(openCommentsButton)
        return $0
    }(UIView())
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(customUIView)
        setupConstraints()
    }
    
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            customUIView.topAnchor.constraint(equalTo: contentView.topAnchor),
            customUIView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            customUIView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            customUIView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            profileImage.leadingAnchor.constraint(equalTo: customUIView.leadingAnchor, constant: 10),
            profileImage.topAnchor.constraint(equalTo: customUIView.topAnchor, constant: 10),
            
            
            topUsernameLabel.leadingAnchor.constraint(equalTo: profileImage.trailingAnchor, constant: 5),
            topUsernameLabel.centerYAnchor.constraint(equalTo: profileImage.centerYAnchor),
            
            postImage.topAnchor.constraint(equalTo: profileImage.bottomAnchor, constant: 10),
            postImage.leadingAnchor.constraint(equalTo: customUIView.leadingAnchor),
            postImage.trailingAnchor.constraint(equalTo: customUIView.trailingAnchor),
            
            heartButton.leadingAnchor.constraint(equalTo: customUIView.leadingAnchor, constant: 10),
            heartButton.topAnchor.constraint(equalTo: postImage.bottomAnchor, constant: 10),
            
            likesCount.leadingAnchor.constraint(equalTo: heartButton.trailingAnchor, constant: 5),
            likesCount.centerYAnchor.constraint(equalTo: heartButton.centerYAnchor),
            
            bottomUsernameLabel.leadingAnchor.constraint(equalTo: customUIView.leadingAnchor, constant: 10),
            bottomUsernameLabel.topAnchor.constraint(equalTo: heartButton.bottomAnchor, constant: 5),
            
            postText.topAnchor.constraint(equalTo: bottomUsernameLabel.bottomAnchor, constant: 3),
            postText.leadingAnchor.constraint(equalTo: customUIView.leadingAnchor, constant: 10),
            postText.trailingAnchor.constraint(equalTo: customUIView.trailingAnchor, constant: -10),
            postText.bottomAnchor.constraint(equalTo: customUIView.bottomAnchor, constant: -10),
            openCommentsButton.leadingAnchor.constraint(equalTo: likesCount.trailingAnchor, constant: 10),
            openCommentsButton.topAnchor.constraint(equalTo: postImage.bottomAnchor, constant: 10)
        ])
    }
    
    func configurateCell(with post: Post) {
        topUsernameLabel.text = post.smallUserInfo?.userName
        bottomUsernameLabel.text = post.smallUserInfo?.userName
        postText.text = post.postText
        profileImage.image = .nick
        if post.likesCount > 0 {
            likesCount.isHidden = false
            likesCount.text = "\(post.likesCount)"
        } else {
            likesCount.isHidden = true
        }
        if let url = URL(string: post.photoURL) {
            postImage.sd_setImage(with: url,
                                  placeholderImage: UIImage(named: "placeholder")
            )
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


extension UILabel {
    static func postLabel(font: UIFont, textColor: UIColor = .labelColour) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.font = font
        label.textColor = textColor
        return label
    }
}
