//
//  CommitInfoView.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

class CommitInfoView: UIView {
    private let commitMessage: DSIconBadgeView = {
        let badgeView = DSIconBadgeView()
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        return badgeView
    }()

    private let authorAndDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .DSCaption
        label.textColor = .tertiaryLabel
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setupView() {
        translatesAutoresizingMaskIntoConstraints = false

        addSubview(commitMessage)
        addSubview(authorAndDateLabel)

        NSLayoutConstraint.activate([
            commitMessage.topAnchor.constraint(equalTo: topAnchor),
            commitMessage.leadingAnchor.constraint(equalTo: leadingAnchor),

            authorAndDateLabel.topAnchor.constraint(equalTo: commitMessage.bottomAnchor, constant: 8),
            authorAndDateLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4),
            authorAndDateLabel.bottomAnchor.constraint(equalTo: bottomAnchor)

        ])
    }
    func configure(_ commit: Commit) {
        let config = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
        let image = UIImage(systemName: "arrow.triangle.branch", withConfiguration: config)

        commitMessage.configure(with: .init(text: commit.message, image: image, tintColor: .tertiaryLabel))
        authorAndDateLabel.text = "by \(commit.authorName) • \(commit.date)"
    }

    func configureError(_ errorMessage: String) {
        let config = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
        let image = UIImage(systemName: "exclamationmark.transmission", withConfiguration: config)

        commitMessage.configure(with: .init(text: errorMessage, image: image, tintColor: .red))
        authorAndDateLabel.text = "by Unkown • Unknown"
    }
}
