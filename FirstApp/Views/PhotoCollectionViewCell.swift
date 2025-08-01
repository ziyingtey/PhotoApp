//
//  PhotoCollectionViewCell.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import UIKit
import SDWebImage

class PhotoCollectionViewCell: UICollectionViewCell {
    
    // MARK: - Properties
    static let identifier = "PhotoCollectionViewCell"
    
    private let imageView = UIImageView()
    private let userLabel = UILabel()
    private let likesLabel = UILabel()
    private let gradientLayer = CAGradientLayer()
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = contentView.bounds
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.sd_cancelCurrentImageLoad()
        imageView.image = nil
        userLabel.text = nil
        likesLabel.text = nil
    }
    
    // MARK: - Setup Methods
    private func setupUI() {
        contentView.layer.cornerRadius = 8
        contentView.clipsToBounds = true
        
        // Configure image view
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        // Configure gradient layer for text overlay
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.7).cgColor
        ]
        gradientLayer.locations = [0.6, 1.0]
        imageView.layer.addSublayer(gradientLayer)
        
        // Configure user label
        userLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        userLabel.textColor = .white
        userLabel.numberOfLines = 1
        userLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Configure likes label
        likesLabel.font = UIFont.systemFont(ofSize: 10, weight: .regular)
        likesLabel.textColor = .white
        likesLabel.numberOfLines = 1
        likesLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Add subviews
        contentView.addSubview(imageView)
        contentView.addSubview(userLabel)
        contentView.addSubview(likesLabel)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Image view constraints
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            // User label constraints
            userLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            userLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            userLabel.bottomAnchor.constraint(equalTo: likesLabel.topAnchor, constant: -2),
            
            // Likes label constraints
            likesLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            likesLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            likesLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    // MARK: - Configuration
    func configure(with photo: UnsplashPhoto) {
        // Load image with SDWebImage
        if let url = URL(string: photo.urls.small) {
            imageView.sd_setImage(
                with: url,
                placeholderImage: UIImage(systemName: "photo"),
                options: [.progressiveLoad, .retryFailed],
                completed: nil
            )
        }
        
        // Set labels
        userLabel.text = photo.user.name
        likesLabel.text = "♥ \(photo.likes)"
    }
} 
