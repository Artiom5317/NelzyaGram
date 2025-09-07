//
//  CommentCell.swift
//  NelzyaGram
//
//  Created by Artiom on 18.08.25.
//

import UIKit


class CommentCell: UITableViewCell {
    static let identifier: String = "CommentCell"
    
    lazy var profileImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.widthAnchor.constraint(equalToConstant: 35).isActive = true
        $0.heightAnchor.constraint(equalToConstant: 35).isActive = true
        $0.layer.cornerRadius = 17.5
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        return $0
    }(UIImageView())
    lazy var usernameLabel: UILabel = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .systemFont(ofSize: 14, weight: .bold)
        $0.textColor = .labelColour
        return $0
    }(UILabel())
    
    lazy var commentLabel: UILabel = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .systemFont(ofSize: 12, weight: .regular)
        $0.textColor = .labelColour
        $0.numberOfLines = 0
        return $0
    }(UILabel())
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(profileImage)
        contentView.addSubview(usernameLabel)
        contentView.addSubview(commentLabel)
        contentView.backgroundColor = .commentsBG
        
        setupConstraints()
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            profileImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            profileImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            
            usernameLabel.topAnchor.constraint(equalTo: profileImage.topAnchor, constant: 0),
            usernameLabel.leadingAnchor.constraint(equalTo: profileImage.trailingAnchor, constant: 10),
            
            commentLabel.leadingAnchor.constraint(equalTo: profileImage.trailingAnchor, constant: 10),
            commentLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            commentLabel.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: 3),
            commentLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
        ])
    }
    
    func setupCell(with comment: Comment) {
        profileImage.image = .nick
        usernameLabel.text = comment.nameAndPhoto?.userName
        commentLabel.text = comment.commentText
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
