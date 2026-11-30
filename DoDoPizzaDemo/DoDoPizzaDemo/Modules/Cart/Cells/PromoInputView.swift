import UIKit
import SnapKit

class PromoInputView: UIView {
    
    
    private lazy var promoTextField: UIView = {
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
    
    override init(frame: CGRect) {
        super .init(frame: frame)
        
        setupViews()
        setupConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupViews() {
        backgroundColor = .white
        
        addSubview(promoTextField)
        
    }
    
    func setupConstraints() {
        promoTextField.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(16)
            make.top.bottom.equalToSuperview().inset(12)
        }
    }
    
    func activate() {
        promoTextField.becomeFirstResponder()
        
    }
    
    func deactivate() {
        promoTextField.resignFirstResponder()
        isHidden = true
    }
    
}

extension PromoInputView: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        deactivate()
        
        return true
    }
}

