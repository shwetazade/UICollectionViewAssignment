import UIKit

/**
 Custom reusable view used as a section header in the Settings collection view.
 Handles expand/collapse using tap gestures and section deletion using a long-press gesture.
 */

class SettingsSectionHeaderView: UICollectionReusableView {

    // MARK: - Properties

    static let identifier = "SettingsSectionHeaderView"

    let titleLabel = UILabel()

    private let arrowImageView = UIImageView(
        image: UIImage(systemName: "chevron.down")
    )

    var onTap: (() -> Void)?
    var onDelete: (() -> Void)?

    // MARK: - Initialization

    override init(frame: CGRect) {
        super.init(frame: frame)

        setupUI()
        setupGestures()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - UI Setup

    private func setupUI() {
        titleLabel.font = .systemFont(ofSize: 14, weight: .medium)
        titleLabel.textColor = .secondaryLabel
        
        let stackView = UIStackView(arrangedSubviews: [titleLabel, arrowImageView])
        stackView.spacing = 6
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stackView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    // MARK: - Gestures

    private func setupGestures() {

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(headerTapped)
        )
        addGestureRecognizer(tapGesture)

        let longPressGesture = UILongPressGestureRecognizer(
            target: self,
            action: #selector(headerLongPressed)
        )
        addGestureRecognizer(longPressGesture)
    }

    // MARK: - Update Header

    func setExpanded(_ expanded: Bool) {
        arrowImageView.image = UIImage(
            systemName: expanded ? "chevron.down" : "chevron.right"
        )
    }

    // MARK: - Actions

    @objc private func headerTapped() {
        onTap?()
    }

    @objc private func headerLongPressed() {
        onDelete?()
    }
}
