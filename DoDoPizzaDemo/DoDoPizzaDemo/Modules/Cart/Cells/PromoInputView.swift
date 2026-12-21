import UIKit
import SnapKit

final class PromoInputView: UIView {
    
    // MARK: - UI Components
    private lazy var promoTextField: UITextField = {
        let textField = UITextField()
        
        textField.placeholder = "Промокод"
        textField.font = .systemFont(ofSize: 16)
        textField.backgroundColor = .systemGray6
        textField.layer.cornerRadius = 12
        textField.autocorrectionType = .no
        textField.autocapitalizationType = .allCharacters
        textField.delegate = self
        textField.returnKeyType = .done
        
        return textField
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super .init(frame: frame)
        
        setupViews()
        setupConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

    // MARK: - Update UI
extension PromoInputView {
    func activate() {
        promoTextField.becomeFirstResponder()
    }
    
    func deactivate() {
        promoTextField.resignFirstResponder()
        isHidden = true
    }
}

    
    // MARK: - Layout
extension PromoInputView {
    private func setupViews() {
        backgroundColor = .white
        addSubview(promoTextField)
    }
    
    private func setupConstraints() {
        promoTextField.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(16)
            make.top.bottom.equalToSuperview().inset(12)
        }
    }
}

//MARK: - UITextFieldDelegate
extension PromoInputView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        deactivate()
        return true
    }
}


