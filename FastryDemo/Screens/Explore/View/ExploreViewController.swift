//
//  ExploreViewController.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import Foundation
import UIKit

protocol ExploreViewControllerDelegate: AnyObject {
    func updateCollectionView()
}

final class ExploreViewController : UIViewController{
    
    private var viewModel : ExploreViewModelProtocol
    
    init(viewModel: ExploreViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.viewModel.exploreViewDelegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var collectionView : UICollectionView = {
       let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 230, height: 230)
        layout.minimumInteritemSpacing = 5
       
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(BlogListCell.self, forCellWithReuseIdentifier: BlogListCell.cellID)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        applyConstraints()
        viewModel.viewDidLoad()
    }
    
    private func setupUI(){
        self.view.backgroundColor = .systemBackground
        view.addSubviews(collectionView)
    }
    
    private func applyConstraints(){
        NSLayoutConstraint.activate([
            self.collectionView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 10),
            self.collectionView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -10),
            self.collectionView.centerYAnchor.constraint(equalTo: self.view.centerYAnchor),
            self.collectionView.heightAnchor.constraint(equalToConstant: 230)
        ])
    }
}


extension ExploreViewController : UICollectionViewDelegate , UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfItems()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BlogListCell.cellID, for: indexPath) as? BlogListCell else {
            return UICollectionViewCell()
        }
        cell.configureCell(with: viewModel.getBlog(at: indexPath.item))
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.didSelectItem(at: indexPath.row)
    }
}


extension ExploreViewController : ExploreViewControllerDelegate {
    func updateCollectionView() {
        self.collectionView.reloadData()
    }
    
}

#Preview{
    ExploreViewController(viewModel: ExploreViewModel( coordinator: ExploreCoordinator(navigationController: UINavigationController())))
}
