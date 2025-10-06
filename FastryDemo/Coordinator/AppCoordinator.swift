//
//  AppCoordinator.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import UIKit

final class AppCoordinator : CoordinatorProtocol{
    var navigationController: UINavigationController
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    func start() {
        let exploreCoordinator = ExploreCoordinator(navigationController: navigationController)
        exploreCoordinator.start()
    }
    
    
}
