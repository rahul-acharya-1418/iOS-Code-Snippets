//
//  ViewController.swift
//  LoginDemo
//
//  Created by Rahul Acharya on 31/07/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var login: AppButton!
    @IBOutlet weak var signUp: AppButton!
    @IBOutlet weak var guest: AppButton!
    @IBOutlet weak var titleLabel: AppLabel!
    @IBOutlet weak var descriptionLabel: AppLabel!
    @IBOutlet weak var zipcode: ZipCodeAppTextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        signUp.fullText = "Don't have an account? Create Account"
        signUp.rangeText = "Create Account"
        login.buttonStyle = .primary
        signUp.buttonStyle = .secondary
        guest.buttonStyle = .guest
        titleLabel.labelStyle = .title
        descriptionLabel.labelStyle = .description
        zipcode.delegate = self
    }
}

extension ViewController: UITextFieldDelegate {
    
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if textField == zipcode {
            let maxLength = 5
            let currentString = textField.text ?? ""
            guard let stringRange = Range(range, in: currentString) else {
                return false
            }
            
            let newString = currentString.replacingCharacters(
                in: stringRange,
                with: string
            )
            guard newString.count <= maxLength else {
                return false
            }
            zipcode.setValidationStatus(.idle)

            // MARK: -  API Call
            if newString.count == maxLength {
                DispatchQueue.main.async { [weak self] in
                    guard let self else { return }
                    self.zipcode.setValidationStatus(.checking)
                    self.verifyZipcodeCall(with: newString)
                }
            }
        }
        return true
    }
    
    public func verifyZipcodeCall(with zipcodeString: String) {
        // MARK: - API cal...
        DispatchQueue.main.asyncAfter(deadline: .now()+2.5) {
            self.zipcode.setValidationStatus(.verified)
        }
    }
}
