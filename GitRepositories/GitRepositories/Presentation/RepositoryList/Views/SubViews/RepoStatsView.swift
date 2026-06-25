//
//  RepoStatsView.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

final class RepoStatsView: UIView {

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 5
        label.font = .DSSubtitle
        label.textColor = .DSTextSecondary
        return label
    }()

    private let stargazerBadge: DSIconBadgeView = {
        let badgeView = DSIconBadgeView()
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        return badgeView
    }()

    private let forksBadge: DSIconBadgeView = {
        let badgeView = DSIconBadgeView()
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        return badgeView
    }()

    private let languageLabel: DSTagLabel = {
        let label = DSTagLabel()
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

        addSubview(descriptionLabel)
        addSubview(stargazerBadge)
        addSubview(forksBadge)
        addSubview(languageLabel)

        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: topAnchor),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor),

            stargazerBadge.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 22),
            stargazerBadge.leadingAnchor.constraint(equalTo: leadingAnchor),
            stargazerBadge.bottomAnchor.constraint(equalTo: bottomAnchor),

            forksBadge.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 22),
            forksBadge.leadingAnchor.constraint(equalTo: stargazerBadge.trailingAnchor, constant: 4),
            forksBadge.bottomAnchor.constraint(equalTo: bottomAnchor),

            languageLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10),
            languageLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            languageLabel.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    func configure(description: String?, starsCount: Int, forksCount: Int, language: String?) {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium)

        descriptionLabel.text = description

        stargazerBadge.configure(
            with: .init(
                text: String(starsCount),
                image: UIImage(systemName: "star.fill", withConfiguration: iconConfig),
                tintColor: .systemYellow))

        forksBadge.configure(
            with: .init(
                text: String(forksCount),
                image: UIImage(systemName: "tuningfork", withConfiguration: iconConfig),
                tintColor: .systemBlue))

        if let language = language {
            languageLabel.configure(text: language, backgroundColor: .DSLanguageColor(for: language))
            languageLabel.isHidden = false
        } else {
            languageLabel.isHidden = true
        }
    }
}
