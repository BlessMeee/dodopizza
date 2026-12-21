import UIKit
import SnapKit

final class AddressTypeView: UIView {
    
    // MARK: - Properties
    private(set) var selectedType: AddressType = .other {
        didSet {
            updateButtons()
        }
    }
    
    // MARK: - UI Components
    private let homeButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Дом"
        configuration.image = UIImage(systemName: "house.fill")
        configuration.imagePadding = 6
        
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        configuration.contentInsets = NSDirectionalEdgeInsets (top: 8, leading: 18, bottom: 8, trailing: 18)
        
        return UIButton(configuration: configuration)
    }()
    
    private let workButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Работа"
        configuration.image = UIImage(systemName: "briefcase.fill")
        configuration.imagePadding = 6
        
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        configuration.contentInsets = NSDirectionalEdgeInsets (top: 8, leading: 18, bottom: 8, trailing: 18)
        
        return UIButton(configuration: configuration)
    }()
    
    private let otherButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Другое"
        configuration.image = UIImage(systemName: "mappin")
        configuration.imagePadding = 6
        
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        configuration.contentInsets = NSDirectionalEdgeInsets (top: 8, leading: 18, bottom: 8, trailing: 18)
        
        return UIButton(configuration: configuration)
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        
        return stack
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super .init(frame: frame)
        setupViews()
        setupConstraints()
        updateButtons()
        setupActions()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
// MARK: - Update UI
extension AddressTypeView {
    
    private func updateButtons() {
        homeButton.configuration?.baseBackgroundColor = selectedType == .home ? .systemOrange : .systemGray6
        
        workButton.configuration?.baseBackgroundColor = selectedType == .work ? .systemOrange : .systemGray6
        
        otherButton.configuration?.baseBackgroundColor = selectedType == .other ? .systemOrange : .systemGray6
    }
    
    func selectType(_ type: AddressType) {
        selectedType = type
    }
}

// MARK: - Observers
extension AddressTypeView {
    private func setupActions() {
        homeButton.addAction(UIAction { [weak self] _ in
            self?.selectedType = .home }, for: .touchUpInside)
        
        workButton.addAction(UIAction { [weak self] _ in
            self?.selectedType = .work }, for: .touchUpInside)
        
        otherButton.addAction(UIAction { [weak self] _ in
            self?.selectedType = .other }, for: .touchUpInside)
    }
}

// MARK: - Layout
extension AddressTypeView {
    
    private func setupViews() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(homeButton)
        stackView.addArrangedSubview(workButton)
        stackView.addArrangedSubview(otherButton)
    }
    
    private func setupConstraints() {
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        homeButton.snp.makeConstraints { make in
            make.height.equalTo(36)
        }
        
        workButton.snp.makeConstraints { make in
            make.height.equalTo(36)
        }
        
        otherButton.snp.makeConstraints { make in
            make.height.equalTo(36)
        }
        
    }
}

