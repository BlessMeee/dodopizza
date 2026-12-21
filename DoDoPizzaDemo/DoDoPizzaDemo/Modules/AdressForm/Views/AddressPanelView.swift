import UIKit
import SnapKit

final class AddressPanelView: UIView {
    
    // MARK: - Properties
    private var timer: Timer?
    private let delayValue: Double = 2.0
    
    // MARK: - Callbacks
    var onSaveButtonTap: (() -> Void)?
    var onAddressChanged: ((String) -> Void)?
    var onMyAddressTap: (() -> Void)?
    
    // MARK: - UI Components
    private let addressView = AddressView()
    let deliveryDetailView = DeliveryDetailView()
    private let addressHeaderView = AddressHeaderView()
    let addressTypeView = AddressTypeView()
    private let saveButton = SaveButton()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.distribution = .fill
        
        stack.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)
        stack.isLayoutMarginsRelativeArrangement = true
        return stack
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super .init(frame: frame)
        
        setupView()
        setupConstraints()
        observe()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    
    // MARK: - Event Handler
extension AddressPanelView {
    @objc private func addressTextFieldChanged(_ sender: UITextField) {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(timeInterval: delayValue, target: self, selector: #selector(timerAction), userInfo: nil, repeats: false)
    }
    
    @objc private func timerAction() {
        if let addressText = addressView.addressTextField.text {
            onAddressChanged?(addressText)
        }
    }
}
    // MARK: - Update UI
extension AddressPanelView {
    
    func update(_ addressText: String) {
        addressView.addressTextField.text = addressText
    }
}
    // MARK: - Observers
extension AddressPanelView {
    private func observe() {
        addressView.addressTextField.addTarget(self, action: #selector(addressTextFieldChanged(_:)), for: .editingChanged)
        
        addressHeaderView.onMyAddressButtonTap = { [weak self] in
            self?.onMyAddressTap?()
        }
        
        saveButton.addAction(UIAction { [weak self] _ in
            self?.onSaveButtonTap?() }, for: .touchUpInside)
    }
}
    // MARK: - Layout
extension AddressPanelView {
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
}
    

    
    
    



