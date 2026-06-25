//
//  DSIconBadgeView.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

class DSIconBadgeView: UIView {
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = .DSCaption
        label.textColor = .DSTextSecondary
        label.translatesAutoresizingMaskIntoConstraints = false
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
        addSubview(valueLabel)
        addSubview(iconImageView)

        NSLayoutConstraint.activate([
            iconImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 16),
            iconImageView.heightAnchor.constraint(equalToConstant: 16),

            valueLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 4),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            valueLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    func configure(with config: DSIconBadgeViewConfiguration) {
        valueLabel.text = config.text
        iconImageView.image = config.image
        iconImageView.tintColor = config.tintColor
        valueLabel.textColor = config.tintColor
    }
}

// Do i need this?

struct DSIconBadgeViewConfiguration {
    let text: String
    let image: UIImage?
    let tintColor: UIColor
}
