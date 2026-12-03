//
//  ZipCodeAppTextField.swift
//  LoginDemo
//
//  Created by Rahul Acharya on 03/12/26.
//

import UIKit

class ZipCodeAppTextField: AppTextField {

    // MARK: - Validation Status

    enum ValidationStatus {
        case idle
        case checking
        case verified
        case invalid
    }

    // MARK: - Properties

    private var validationStatus: ValidationStatus = .idle

    private lazy var validationLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.medium.font(size: 12)
        label.textAlignment = .right
        label.numberOfLines = 1
        return label
    }()

    private lazy var validationIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        return indicator
    }()

    private let validationViewWidth: CGFloat = 105

    // MARK: - Validation UI

    func setValidationStatus(_ status: ValidationStatus) {

        validationStatus = status

        let containerView = UIView(
            frame: CGRect(
                x: 0,
                y: 0,
                width: validationViewWidth,
                height: 44
            )
        )
        containerView.isUserInteractionEnabled = false
        
        switch status {

        case .idle:

            validationIndicator.stopAnimating()
            rightView = nil
            rightViewMode = .never

        case .checking:

            validationIndicator.color = .systemBlue
            validationIndicator.startAnimating()

            validationLabel.text = "Checking..."
            validationLabel.textColor = .systemBlue

            containerView.addSubview(validationLabel)
            containerView.addSubview(validationIndicator)

            validationLabel.translatesAutoresizingMaskIntoConstraints = false
            validationIndicator.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                validationLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                validationLabel.trailingAnchor.constraint(equalTo: validationIndicator.leadingAnchor, constant: -5),

                validationIndicator.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                validationIndicator.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -8)
            ])

            rightView = containerView
            rightViewMode = .always

        case .verified:

            validationIndicator.stopAnimating()

            validationLabel.text = "Verified"
            validationLabel.textColor = .systemGreen

            containerView.addSubview(validationLabel)
            validationLabel.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                validationLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                validationLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -8)
            ])

            rightView = containerView
            rightViewMode = .always

        case .invalid:

            validationIndicator.stopAnimating()

            validationLabel.text = "Invalid"
            validationLabel.textColor = .systemRed

            containerView.addSubview(validationLabel)
            validationLabel.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                validationLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                validationLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -8)
            ])

            rightView = containerView
            rightViewMode = .always
        }

        setNeedsLayout()
    }

    // MARK: - Text Insets

    override func textRect(forBounds bounds: CGRect) -> CGRect {
        insetRect(for: bounds)
    }

    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        insetRect(for: bounds)
    }

    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        insetRect(for: bounds)
    }

    private func insetRect(for bounds: CGRect) -> CGRect {

        let rightInset = validationStatus == .idle
            ? 20
            : validationViewWidth + 10

        return bounds.inset(
            by: UIEdgeInsets(
                top: 0,
                left: 20,
                bottom: 0,
                right: rightInset
            )
        )
    }
}
