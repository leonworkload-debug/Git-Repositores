//
//  RepoCellView.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import UIKit

final class RepoCellView: UITableViewCell {

    static let reuseIdentifier = "RepoCell"

    var onRetryTapped: (() -> Void)?

    private let headerView = RepoHeaderView()
    private let statsView = RepoStatsView()
    private let separatorView = DSSeparatorView()
    private let commitInfoView: CommitInfoView = {
        let view = CommitInfoView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let shimmerLine: ShimmerView = {
        let view = ShimmerView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .DSCellBackground
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 8
        view.layer.masksToBounds = false
        return view
    }()

    private let retryButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(pointSize: 14, weight: .medium)
        button.setImage(UIImage(systemName: "arrow.clockwise", withConfiguration: config), for: .normal)
        button.tintColor = .gray
        button.isHidden = true
        return button
    }()

    private var shimmerBottomConstraint: NSLayoutConstraint!
    private var commitBottomConstraint: NSLayoutConstraint!

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        shimmerLine.stopAnimating()
        shimmerLine.isHidden = true
        commitInfoView.isHidden = true
        retryButton.isHidden = true
        onRetryTapped = nil
    }

    private func setupCell() {
        selectionStyle = .none
        retryButton.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)
        setupContainerView()
        setupLayout()
    }

    @objc private func retryTapped() {
        onRetryTapped?()
    }

    private func setupContainerView() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.addSubview(containerView)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }

    private func setupLayout() {

        containerView.addSubview(headerView)
        containerView.addSubview(statsView)
        containerView.addSubview(separatorView)
        containerView.addSubview(shimmerLine)
        containerView.addSubview(commitInfoView)
        containerView.addSubview(retryButton)

        shimmerBottomConstraint = shimmerLine.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -10)
        commitBottomConstraint = commitInfoView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -10)

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 10),
            headerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            headerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),

            statsView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 10),
            statsView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            statsView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),

            separatorView.topAnchor.constraint(equalTo: statsView.bottomAnchor, constant: 10),
            separatorView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            separatorView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),

            shimmerLine.topAnchor.constraint(equalTo: separatorView.bottomAnchor, constant: 10),
            shimmerLine.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            shimmerLine.widthAnchor.constraint(equalToConstant: 200),
            shimmerLine.heightAnchor.constraint(equalToConstant: 20),

            commitInfoView.topAnchor.constraint(equalTo: separatorView.bottomAnchor, constant: 10),
            commitInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),

            retryButton.centerYAnchor.constraint(equalTo: commitInfoView.centerYAnchor),
            retryButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10)
        ])
    }

    func configure(repository: Repository) {
        headerView.configure(title: repository.name, owner: repository.ownerName)

        
        statsView.configure(
            description: repository.description,
            starsCount: repository.starsCount,
            forksCount: repository.forksCount,
            language: repository.language
        )

        if let commit = repository.lastCommit {
            showCommitInfo { commitInfoView.configure(commit) }
        } else if repository.commitFetchFailed {
            showCommitInfo {
                commitInfoView.configureError("Failed to load commit info")
                retryButton.isHidden = false
            }
        } else {
            showShimmer()
        }
    }

    private func showCommitInfo(_ additionalConfig: () -> Void) {
        shimmerLine.stopAnimating()
        shimmerLine.isHidden = true
        commitInfoView.isHidden = false

        shimmerBottomConstraint.isActive = false
        commitBottomConstraint.isActive = true

        additionalConfig()
    }

    private func showShimmer() {
        commitInfoView.isHidden = true
        shimmerLine.isHidden = false

        commitBottomConstraint.isActive = false
        shimmerBottomConstraint.isActive = true

        DispatchQueue.main.async {
            self.shimmerLine.startAnimating()
        }
    }
}
