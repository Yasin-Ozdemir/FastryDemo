//
//  BlogDetailViewController.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import UIKit

protocol BlogDetailViewControllerDelegate: AnyObject {
    func showStory(blog: Blog)
}

final class BlogDetailViewController: UIViewController {
    private var viewModel: BlogDetailViewModelProtocol

    private lazy var closeButton: UIButton = {
        let button = UIButton()
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "xmark")
        config.baseForegroundColor = .label
        button.configuration = config
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(close), for: .touchUpInside)
        return button
    }()

    private var progressView: UIProgressView = {
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.progress = 0
        progressView.trackTintColor = .gray
        progressView.progressTintColor = .darkGray
        progressView.translatesAutoresizingMaskIntoConstraints = false
        return progressView
    }()

    private var blogStoryView = BlogStoryView()

    init(viewModel: BlogDetailViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.viewModel.viewDelegate = self
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        applyConstraints()
        viewModel.viewDidLoad()
    }

    private func setupUI() {
        self.view.backgroundColor = .systemBackground
        self.view.addSubviews(closeButton, blogStoryView , progressView)
        setupGestures()
        setupProgress()
    }

    private func applyConstraints() {
        NSLayoutConstraint.activate([
            
            progressView.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor, constant: 10),
            progressView.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 10),
            progressView.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -10),
            progressView.heightAnchor.constraint(equalToConstant: 4),
           
            closeButton.topAnchor.constraint(equalTo: progressView.bottomAnchor, constant: 10),
            closeButton.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 10),
            closeButton.heightAnchor.constraint(equalToConstant: 20),
            closeButton.widthAnchor.constraint(equalToConstant: 20),

            blogStoryView.topAnchor.constraint(equalTo: closeButton.bottomAnchor),
            blogStoryView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
            blogStoryView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
            blogStoryView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor)
            ])
    }

    private func setupProgress() {
        viewModel.onProgressUpdate = { [weak self] progress in
            guard let self else{
                return
            }
            self.progressView.setProgress(progress, animated: true)
        }
    }

    private func setupGestures() {
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        view.addGestureRecognizer(tapGestureRecognizer)
    }

    @objc private func close() {
        viewModel.closeBlogDetail()
    }

    @objc private func handleTap(_ gesture: UITapGestureRecognizer) {
        let location = gesture.location(in: self.view)
        if location.x < view.bounds.midX {
            viewModel.showPrevStory()
        } else {
            viewModel.showNextStory()
        }
    }

}


extension BlogDetailViewController: BlogDetailViewControllerDelegate {
    func showStory(blog: Blog) {
        blogStoryView.configureView(blog: blog)
    }
}
