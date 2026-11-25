//
//  StartViewControllerTwo.swift
//  LoginDemo
//
//  Created by Rahul Acharya on 25/11/26.
//

import UIKit
import SafariServices

class StartViewControllerTwo: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var privacyTextView: AppTextview!

    override func viewDidLoad() {
        super.viewDidLoad()
        configurePrivacyTextView()
    }
    
    private func configurePrivacyTextView() {
        let fullText = "By signing up, you agree to our Terms & Conditions. See how we use your data in our Privacy Policy."
        let rangeOneText = "Terms & Conditions"
        let rangeTwoText = "Privacy Policy."

        
        let attributedString = NSMutableAttributedString(
            string: fullText,
            attributes: [
                .font: AppFont.regular.font(size: 14),
                .foregroundColor: UIColor.white
            ]
        )

        let rangeOne = (fullText as NSString).range(of: rangeOneText)
        attributedString.addAttributes([
            .font: AppFont.bold.font(size: 14),
            .foregroundColor: UIColor.backgroundSecondary,
            .link: URL(string: "https://example.com")!
        ], range: rangeOne)

        let rangeTwo = (fullText as NSString).range(of: rangeTwoText)
        attributedString.addAttributes([
            .font: AppFont.bold.font(size: 14),
            .foregroundColor: UIColor.backgroundSecondary,
            .link: URL(string: "https://example.com")!
        ], range: rangeTwo)

        privacyTextView.attributedText = attributedString
        privacyTextView.backgroundColor = .clear
        privacyTextView.isEditable = false
        privacyTextView.isSelectable = true
        privacyTextView.isScrollEnabled = false
        privacyTextView.textContainerInset = .zero
        privacyTextView.textContainer.lineFragmentPadding = 0
        privacyTextView.linkTextAttributes = [:]
        privacyTextView.delegate = self
        privacyTextView.textAlignment = .center
    }
/*
 // OLD Method
 func textView(
      _ textView: UITextView,
      shouldInteractWith URL: URL,
      in characterRange: NSRange,
      interaction: UITextItemInteraction
  ) -> Bool {

      let safariVC = SFSafariViewController(url: URL)
      present(safariVC, animated: true)

      return false
  }
 */
    
    // Source - https://stackoverflow.com/a/77552877
    // Posted by HangarRash, modified by community. See post 'Timeline' for change history
    // Retrieved 2026-11-25, License - CC BY-SA 4.0
    func textView(_ textView: UITextView, primaryActionFor textItem: UITextItem, defaultAction: UIAction) -> UIAction? {
        if case .link(let url) = textItem.content {
            let safariVC = SFSafariViewController(url: url)
            present(safariVC, animated: true)
        }
        return nil
    }
}

final class AppTextview: UITextView {
    // Source - https://stackoverflow.com/a/44878203
    // Posted by Max Chuquimia, modified by community. See post 'Timeline' for change history
    // Retrieved 2026-11-25, License - CC BY-SA 4.0
    // https://stackoverflow.com/a/44878203

    // Inside a UITextView subclass:
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {

        guard let pos = closestPosition(to: point) else { return false }

        guard let range = tokenizer.rangeEnclosingPosition(pos, with: .character, inDirection: .layout(.left)) else { return false }

        let startIndex = offset(from: beginningOfDocument, to: range.start)

        return attributedText.attribute(.link, at: startIndex, effectiveRange: nil) != nil
    }

}
