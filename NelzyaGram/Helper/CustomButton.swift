//
//  CustomButton.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import UIKit

class CustomButton: UIButton {

    init(bg: UIColor = .orange, cornerRadius: CGFloat = 20, primaryAction: UIAction? = nil) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        heightAnchor.constraint(equalToConstant: 50).isActive = true
        backgroundColor = bg
        setTitleColor(.white, for: .normal)
        layer.cornerRadius = cornerRadius
        if let action = primaryAction {
            addAction(action, for: .primaryActionTriggered)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
