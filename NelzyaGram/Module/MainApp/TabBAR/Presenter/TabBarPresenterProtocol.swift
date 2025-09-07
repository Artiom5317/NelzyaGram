//
//  TabBarPresenterProtocol.swift
//  NelzyaGram
//
//  Created by Artiom on 08.08.25.
//
import Foundation



protocol TabBarPresenterProtocol: AnyObject {
    
}

class TabBarPresenter: TabBarPresenterProtocol {
    weak var view: TabBarViewProtocol?
    
    init(view: TabBarViewProtocol) {
        self.view = view
    }
}
