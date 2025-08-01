//
//  PhotoDetailViewController.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 31/07/2025.
//




import UIKit
import SDWebImage

class PhotoDetailViewController: UIViewController {
    
    private let photo: UnsplashPhoto
    
    private let imageView = UIImageView()
    private let nameLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let likesLabel = UILabel()
    private let downloadButton = UIButton(type: .system)
    
    init(photo: UnsplashPhoto) {
        self.photo = photo
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupViews()
        configureData()
    }
    
    private func setupViews() {
        // Image view
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        // Name label
        nameLabel.font = .boldSystemFont(ofSize: 16)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Description label
        descriptionLabel.font = .systemFont(ofSize: 14)
        descriptionLabel.textColor = .darkGray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Likes label
        likesLabel.font = .systemFont(ofSize: 14)
        likesLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Download button
        downloadButton.setTitle("Download", for: .normal)
        downloadButton.addTarget(self, action: #selector(downloadImage), for: .touchUpInside)
        downloadButton.translatesAutoresizingMaskIntoConstraints = false

        // Add subviews
        [imageView, nameLabel, descriptionLabel, likesLabel, downloadButton].forEach {
            view.addSubview($0)
        }
        
        // Layout
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: view.widthAnchor),

            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            
            likesLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
            likesLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            
            downloadButton.topAnchor.constraint(equalTo: likesLabel.bottomAnchor, constant: 16),
            downloadButton.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor)
        ])
    }
    
    private func configureData() {
        if let url = URL(string: photo.urls.regular) {
            imageView.sd_setImage(with: url)
        }
        nameLabel.text = "By: \(photo.user.name)"
        descriptionLabel.text = photo.description ?? "No description provided."
        likesLabel.text = "♥️ \(photo.likes) likes"
    }
    
    @objc private func downloadImage() {
        guard let url = URL(string: photo.urls.full) else { return }
        UIApplication.shared.open(url)
    }
}


