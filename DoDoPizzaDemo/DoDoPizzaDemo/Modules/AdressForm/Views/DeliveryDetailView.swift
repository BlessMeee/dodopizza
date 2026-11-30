import UIKit
import SnapKit

class DeliveryDetailView: UIView {
    
    let entranceTextField = DeliveryDetailView.makeTextField(placeholder: "Подъезд")
    let intercomTextField = DeliveryDetailView.makeTextField(placeholder: "Домофон")
    let floorTextField = DeliveryDetailView.makeTextField(placeholder: "Этаж")
    let apartmentTextField = DeliveryDetailView.makeTextField(placeholder: "Квартира")
    let deliveryInstructions = DeliveryDetailView.makeTextField(placeholder: "Комментарий для курьера")
    
    
    
    private let firstRowStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = 8
        return stack
    }()
    
    private let secondRowStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = 8
        return stack
    }()
    
    private let mainStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        
        return stack
    }()
    
    override init(frame: CGRect) {
        super .init(frame: frame)
        setupViews()
        setupConstraints()
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}


extension DeliveryDetailView {
    
    func setupViews() {
        addSubview(mainStackView)
        
        firstRowStack.addArrangedSubview(entranceTextField)
        firstRowStack.addArrangedSubview(intercomTextField)
        
        secondRowStack.addArrangedSubview(floorTextField)
        secondRowStack.addArrangedSubview(apartmentTextField)
        
        mainStackView.addArrangedSubview(firstRowStack)
        mainStackView.addArrangedSubview(secondRowStack)
        mainStackView.addArrangedSubview(deliveryInstructions)
        
        
        entranceTextField.delegate = self
        intercomTextField.delegate = self
        floorTextField.delegate = self
        apartmentTextField.delegate = self
        deliveryInstructions.delegate = self
    }
    
    func setupConstraints() {
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        firstRowStack.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        secondRowStack.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        deliveryInstructions.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
    }
    
    private static func makeTextField(placeholder: String) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .none
        textField.backgroundColor = .systemGray6
        textField.layer.cornerRadius = 12
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1))
        
        textField.leftViewMode = .always
        return textField
    }
    
}


extension DeliveryDetailView: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
