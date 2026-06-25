//
//  DSLanguageTag.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

class DSTagLabel: UIView {

    let fancyLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.font = .DSTag
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setupViews() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubview(fancyLabel)
        layer.cornerRadius = 4
        clipsToBounds = true

        NSLayoutConstraint.activate([
            fancyLabel.topAnchor.constraint(equalTo: topAnchor, constant: 4),
            fancyLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -4),
            fancyLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            fancyLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8)
        ])
    }

    func configure(text: String, backgroundColor: UIColor = .systemBlue) {
        fancyLabel.text = text
        self.backgroundColor = backgroundColor
    }
}
