import UIKit
import SnapKit

class AddressPanelView: UIView {
    
    var onSaveButtonTap: (() -> Void)?
    var onAddressChanged: ((String) -> Void)?
    var onMyAddressTap: (() -> Void)?
    
    var timer: Timer?
    var delayValue: Double = 2.0
    
    let addressView = AddressView()
    let deliveryDetailView = DeliveryDetailView()
    let addressHeaderView = AddressHeaderView()
    let addressTypeView = AddressTypeView()
    
    let saveButton = SaveButton()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.distribution = .fill
        
        stack.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)
        stack.isLayoutMarginsRelativeArrangement = true
        return stack
    }()
    
    override init(frame: CGRect) {
        super .init(frame: frame)
        
        setupView()
        setupConstraints()
        observe()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .systemBackground
        self.addSubview(stackView)
        
        stackView.addArrangedSubview(addressHeaderView)
        stackView.addArrangedSubview(addressView)
        stackView.addArrangedSubview(addressTypeView)
        stackView.addArrangedSubview(deliveryDetailView)
        stackView.setCustomSpacing(20, after: deliveryDetailView)
        stackView.setCustomSpacing(12, after: addressTypeView)
        stackView.addArrangedSubview(saveButton)
    }
    
    private func setupConstraints() {
        stackView.snp.makeConstraints { make in
            make.edges.equalTo(self)
        }
    }
    
    func update(_ addressText: String) {
        addressView.addressTextField.text = addressText
    }
    
    func observe() {
        addressView.addressTextField.addTarget(nil, action: #selector(addressTextFieldChanged(_:)), for: .editingChanged)
        
        addressHeaderView.onMyAddressButtonTap = { [weak self] in
            self?.onMyAddressTap?()
        }
        
        saveButton.addAction(UIAction { [weak self] _ in
            self?.onSaveButtonTap?() }, for: .touchUpInside)
    }
    
}

extension AddressPanelView {
    @objc func addressTextFieldChanged(_ sender: UITextField) {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(timeInterval: delayValue, target: self, selector: #selector(timerAction), userInfo: nil, repeats: false)
    }
    
    @objc func timerAction() {
        if let addressText = addressView.addressTextField.text {
            onAddressChanged?(addressText)
        }
    }
}

