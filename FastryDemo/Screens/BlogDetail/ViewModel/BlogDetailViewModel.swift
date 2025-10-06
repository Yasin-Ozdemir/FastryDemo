//
//  BlogDetailViewModel.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import Foundation

protocol BlogDetailViewModelProtocol {
    var viewDelegate: BlogDetailViewControllerDelegate? { get set }
    var onProgressUpdate: ((Float) -> Void)? { get set }
    func closeBlogDetail()
    func showNextStory()
    func showPrevStory()
    func viewDidLoad()
}


final class BlogDetailViewModel: BlogDetailViewModelProtocol {
    weak var viewDelegate: BlogDetailViewControllerDelegate?
    private var coordinator: ExploreCoordinator

    private var blogs: [Blog] = []
    private var currentIndex: Int

    var onProgressUpdate: ((Float) -> Void)?
    private var progressValue: Float = 0.0
    private var timer: Timer?
    private var duration: TimeInterval

    init(blogs: [Blog], currentIndex: Int, coordinator: ExploreCoordinator, duration: TimeInterval) {
        self.blogs = blogs
        self.currentIndex = currentIndex
        self.coordinator = coordinator
        self.duration = duration
    }

    private func currentBlog() -> Blog {
        blogs[currentIndex]
    }
    
    private func showStory() {
        viewDelegate?.showStory(blog: currentBlog())
        startProgress()
    }
    
    func showNextStory() {

        guard currentIndex < blogs.count - 1 else {
            closeBlogDetail()
            return
        }
        currentIndex += 1
        showStory()
    }

    func showPrevStory() {
        guard currentIndex > 0 else {
            return
        }
        currentIndex -= 1
        showStory()
    }

    func viewDidLoad() {
        showStory()
    }

    func closeBlogDetail() {
        coordinator.dismissBlogDetail()
    }

    func startProgress() {
        reset()
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] t in
            guard let self = self else { return }
            self.progressValue += Float(0.05 / self.duration)

            if self.progressValue >= 1.0 {
                self.progressValue = 1.0
                self.onProgressUpdate?(self.progressValue)
                t.invalidate()
                self.showNextStory()
            } else {
                self.onProgressUpdate?(self.progressValue)
            }
        }
    }

    func reset() {
        timer?.invalidate()
        progressValue = 0.0
        onProgressUpdate?(0.0)
    }
}
