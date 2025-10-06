//
//  ExploreCoordinator.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import UIKit

final class ExploreCoordinator: CoordinatorProtocol {
    var navigationController: UINavigationController
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    func start() {
        let viewModel  = ExploreViewModel(coordinator: self)
        let exploreViewController = ExploreViewController(viewModel: viewModel)
        navigationController.pushViewController(exploreViewController, animated: false)
    }
    
    func showBlogDetail(currentIndex: Int , blogs : [Blog]) {
        let blogDetailViewModel = BlogDetailViewModel(blogs: blogs , currentIndex: currentIndex, coordinator: self, duration: 10)
        
        let blogDetailVc = BlogDetailViewController(viewModel: blogDetailViewModel)
        
        blogDetailVc.modalPresentationStyle = .fullScreen
        
        navigationController.present(blogDetailVc, animated: true)
    }
    
    func dismissBlogDetail() {
        navigationController.dismiss(animated: true)
    }
}
