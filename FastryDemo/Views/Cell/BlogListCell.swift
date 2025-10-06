//
//  BlogListCell.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

import UIKit

final class BlogListCell: UICollectionViewCell {
    static let cellID = "blogListCellID"
    private let blogImageView : UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleToFill
        imageView.layer.cornerRadius = 18
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let blogTitleLabel : UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .label
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    
    
    override init(frame: CGRect) {
        
        super.init(frame: frame)
        setupView()
        applyConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView(){
        self.backgroundColor = .systemBackground
        addSubviews(blogImageView , blogTitleLabel)
    }
    
    private func applyConstraints(){
        NSLayoutConstraint.activate([
            
            self.blogImageView.topAnchor.constraint(equalTo: self.topAnchor),
            self.blogImageView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            self.blogImageView.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            self.blogImageView.heightAnchor.constraint(equalToConstant: 170),
            
            self.blogTitleLabel.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            self.blogTitleLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            self.blogTitleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            
        ])
    }
    
    func configureCell(with blog : Blog){
        self.blogImageView.image = UIImage(named: blog.imageName)
        self.blogTitleLabel.text = blog.title
    }
    
}
