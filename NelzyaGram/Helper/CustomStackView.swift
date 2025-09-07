//
//  FormStackView.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import UIKit

class CustomStackView: UIStackView {
    init(views: [UIView]) {
        super.init(frame: .zero)
        axis = .vertical
        spacing = 20
        translatesAutoresizingMaskIntoConstraints = false
        views.forEach { addArrangedSubview($0) }
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
