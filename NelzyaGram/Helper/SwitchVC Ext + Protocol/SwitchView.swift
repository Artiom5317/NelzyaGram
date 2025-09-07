//
//  SwitchView.swift
//  NelzyaGram
//
//  Created by Artiom on 07.08.25.
//

import UIKit


protocol SwitchView: AnyObject {
    func switchVC(goTo: WindowCase)
}

extension SwitchView where Self: UIViewController {
    func switchVC(goTo: WindowCase) {
        NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: goTo])
    }
}

