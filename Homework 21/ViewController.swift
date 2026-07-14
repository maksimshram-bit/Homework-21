import UIKit
import SnapKit

class ViewController: UIViewController {

    private var currentFontSize: CGFloat = 16 {
        didSet {
            updateFontLabel()
            updateTextViewFont()
        }
    }
    
    private lazy var textView = {
        let textView = UITextView()
        textView.font = UIFont.systemFont(ofSize: 16)
        textView.layer.borderColor = UIColor.lightGray.cgColor
        textView.layer.borderWidth = 1
        textView.layer.cornerRadius = 5
        return textView
    }()
    
    private lazy var buttonStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private lazy var buttonView = UIView()
    
    private lazy var fontLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        label.text = "\(Int(currentFontSize))"
        return label
    }()
    
    private lazy var plasButton = {
        let button = UIButton()
        button.setTitle("+", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        button.addTarget(self, action: #selector(increaseTextSize), for: .touchUpInside)
        return button
    }()
    
    private lazy var minusButton = {
        let button = UIButton()
        button.setTitle("-", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        button.addTarget(self, action: #selector(decreaseTextSize), for: .touchUpInside)
        return button
    }()
    
    private lazy var boldTextButton = {
        let button = UIButton()
        button.setTitle("B", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 27, weight: .bold)
        button.addTarget(self, action: #selector(makeTextBold), for: .touchUpInside)
        return button
    }()
    
    private lazy var italicTextButton = {
        let button = UIButton()
        button.setTitle("I", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 27, weight: .bold)
        button.addTarget(self, action: #selector(makeTextItalic), for: .touchUpInside)
        return button
    }()
    
    private lazy var underlinedTextButton = {
        let button = UIButton()
        button.setTitle("U", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 27, weight: .bold)
        button.addTarget(self, action: #selector(makeTextUnderlined), for: .touchUpInside)
        return button
    }()
    
    private lazy var redTextButton = {
        let button = UIButton()
        button.setTitle("Red", for: .normal)
        button.setTitleColor(.red, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 27, weight: .bold)
        button.addTarget(self, action: #selector(makeTextRed), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
}

private extension ViewController {
    func setupUI() {
        view.addSubview(textView)
        view.addSubview(buttonStackView)
        view.addSubview(buttonView)
        
        buttonView.addSubview(fontLabel)
        buttonView.addSubview(plasButton)
        buttonView.addSubview(minusButton)
        
        [boldTextButton, italicTextButton, underlinedTextButton, redTextButton].forEach {
            buttonStackView.addArrangedSubview($0)
        }
        
        fontLabel.snp.makeConstraints { make in
            make.top.equalTo(buttonView.snp.top)
            make.centerX.equalTo(buttonView)
            make.height.equalTo(30)
        }
        
        plasButton.snp.makeConstraints { make in
            make.top.equalTo(fontLabel.snp.bottom)
            make.leading.equalTo(buttonView.snp.leading)
            make.width.equalTo(40)
            make.height.equalTo(20)
        }
        
        minusButton.snp.makeConstraints { make in
            make.top.equalTo(fontLabel.snp.bottom)
            make.trailing.equalTo(buttonView.snp.trailing)
            make.width.equalTo(40)
            make.height.equalTo(20)
        }
        
        textView.snp.makeConstraints { make in
            make.top.equalTo(buttonStackView.snp.bottom).offset(10)
            make.leading.trailing.equalTo(self.view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(self.view.safeAreaLayoutGuide)
        }
        
        buttonStackView.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide).offset(10)
            make.leading.equalTo(self.view.safeAreaLayoutGuide).offset(20)
            make.trailing.equalTo(buttonView.snp.leading)
            make.height.equalTo(50)
        }
        
        buttonView.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide).offset(10)
            make.trailing.equalTo(self.view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(textView.snp.top).inset(10)
            make.height.equalTo(50)
            make.width.equalTo(80)
        }
    }
}

private extension ViewController {
    @objc func makeTextBold() {
        let selectedRange = textView.selectedRange
        let attributedString = NSMutableAttributedString(attributedString: textView.attributedText)
        
        let currentFont = textView.font ?? UIFont.systemFont(ofSize: currentFontSize)
        let isBold = currentFont.fontDescriptor.symbolicTraits.contains(.traitBold)
        let newFont = isBold ? UIFont.systemFont(ofSize: currentFont.pointSize) : UIFont.boldSystemFont(ofSize: currentFont.pointSize)
        
        attributedString.addAttribute(.font, value: newFont, range: selectedRange)
        
        textView.attributedText = attributedString
    }
    
    @objc func makeTextItalic() {
        let selectedRange = textView.selectedRange
        let attributedString = NSMutableAttributedString(attributedString: textView.attributedText)
        
        let currentFont = textView.font ?? UIFont.systemFont(ofSize: currentFontSize)
        let isItalic = currentFont.fontDescriptor.symbolicTraits.contains(.traitItalic)
        let newFont = isItalic ? UIFont.systemFont(ofSize: currentFont.pointSize) : UIFont.italicSystemFont(ofSize: currentFont.pointSize)
        
        attributedString.addAttribute(.font, value: newFont, range: selectedRange)
        
        textView.attributedText = attributedString
    }
    
    @objc func makeTextUnderlined() {
        let selectedRange = textView.selectedRange
        let attributedString = NSMutableAttributedString(attributedString: textView.attributedText)
        
        let hasUnderline = hasAttributeAtRange(.underlineStyle, range: selectedRange)
        
        if hasUnderline {
            attributedString.removeAttribute(.underlineStyle, range: selectedRange)
        } else {
            attributedString.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: selectedRange)
        }
        textView.attributedText = attributedString
    }
    
    @objc func makeTextRed() {
        let selectedRange = textView.selectedRange
        let attributedString = NSMutableAttributedString(attributedString: textView.attributedText)
        
        let isRed = hasAttributeAtRange(.foregroundColor, range: selectedRange, value: UIColor.red as Any)
        
        if isRed {
            attributedString.removeAttribute(.foregroundColor, range: selectedRange)
        } else {
            attributedString.addAttribute(.foregroundColor, value: UIColor.red, range: selectedRange)
        }
        textView.attributedText = attributedString
    }
    
    @objc func increaseTextSize() {
        currentFontSize += 2
    }
    
    @objc func decreaseTextSize() {
        if currentFontSize > 2 {
            currentFontSize -= 2
        }
    }
    
    func updateFontLabel() {
            fontLabel.text = "\(Int(currentFontSize))"
        }

    func updateTextViewFont() {
        textView.font = UIFont.systemFont(ofSize: currentFontSize)
    }
}

private extension ViewController {
    func hasAttributeAtRange(_ attribute: NSAttributedString.Key, range: NSRange, value: Any? = nil) -> Bool {
        guard range.location != NSNotFound, range.length > 0 else {
            return false
        }
        
        let attributedString = textView.attributedText
        var found = false
        
        attributedString?.enumerateAttribute(attribute, in: range, options: []) { attrValue, _, _ in
            if let value = value {
                if let attrValue = attrValue as? AnyObject,
                   let value = value as? AnyObject,
                   attrValue.isEqual(value) {
                    found = true
                }
            } else if attrValue != nil {
                found = true
            }
        }
        
        return found
    }
}

