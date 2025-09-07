//
//  CustomLabel.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import UIKit


extension UILabel {
    static func createLabel(text: String? = nil, font: UIFont = .systemFont(ofSize: 30, weight: .semibold)) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = text
        label.numberOfLines = 0
        label.font = font
        label.textColor = .white
        return label
    }
}















//
//lazy var welcomeLabel: UILabel = {
//    $0.frame = CGRect(x: 40, y: 100, width: view.frame.width - 80, height: 50)
//    $0.text = "Welcome to Attain App"
//    $0.font = .systemFont(ofSize: 28, weight: .bold)
//    $0.numberOfLines = 0
//    return $0
//}(UILabel())
