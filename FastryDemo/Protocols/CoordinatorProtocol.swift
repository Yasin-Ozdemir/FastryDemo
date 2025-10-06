//
//  CoordinatorProtocol.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import UIKit
 
protocol CoordinatorProtocol: AnyObject {
    var navigationController: UINavigationController { get set}
    func start()
}
