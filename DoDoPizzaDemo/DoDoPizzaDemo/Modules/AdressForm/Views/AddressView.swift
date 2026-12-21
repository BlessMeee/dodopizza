import Foundation
import UIKit
import SnapKit

final class AddressView: UIView {
    
    // MARK: - UI Components
    private let discriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Город, улица и дом"
        label.font = UIFont.systemFont(ofSize: 13, weight: .thin)
        return label
    }()
    
    private(set) lazy var addressTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Ваш адрес"
        textField.heightAnchor.constraint(equalToConstant: 24).isActive = true
        textField.delegate = self // мы подписываем делегат тектфилда на класс адресВью адрессВью должен выполнить
        return textField
    }()
    
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .leading
        stack.layer.borderWidth = 2
        stack.layer.borderColor = UIColor.lightGray.cgColor
        stack.layer.cornerRadius = 16
        
        stack.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)
        
        stack.isLayoutMarginsRelativeArrangement = true
        
        return stack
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
    
    // MARK: - Layout
extension AddressView {
    private func setupViews() {
        self.addSubview(stackView)
        stackView.addArrangedSubview(discriptionLabel)
        stackView.addArrangedSubview(addressTextField)
    }
    
    private func setupConstraints() {
        stackView.snp.makeConstraints { make in
            make.top.equalToSuperview().inset(25)
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview().inset(16)
        }
        
    }
}

//MARK: - UITextFieldDelegate
extension AddressView: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
