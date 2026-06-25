//
//  RepoHeaderView.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

final class RepoHeaderView: UIView {

    private let cellImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium)
        imageView.image = UIImage(systemName: "folder.fill", withConfiguration: config)
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .DSTitle
        return label
    }()

    private let ownerLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .DSSubtitle
        label.textColor = .DSTextSecondary
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false

        addSubview(cellImage)
        addSubview(titleLabel)
        addSubview(ownerLabel)

        NSLayoutConstraint.activate([
            cellImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            cellImage.topAnchor.constraint(equalTo: topAnchor),
            cellImage.widthAnchor.constraint(equalToConstant: 40),
            cellImage.heightAnchor.constraint(equalToConstant: 40),

            titleLabel.leadingAnchor.constraint(equalTo: cellImage.trailingAnchor, constant: 5),
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),

            ownerLabel.leadingAnchor.constraint(equalTo: cellImage.trailingAnchor, constant: 5),
            ownerLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor),
            ownerLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            ownerLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    func configure(title: String, owner: String) {
        titleLabel.text = title
        ownerLabel.text = owner
    }
}
