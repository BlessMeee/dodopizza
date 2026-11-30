import UIKit
import SnapKit


final class AddressHeaderView: UIView {
    
    
    var onMyAddressButtonTap: (() -> Void)?
    
    private lazy var countryButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        
        configuration.title = "Россия"
        configuration.image = UIImage(systemName: "globe")
        configuration.imagePadding = 6
        
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        let button = UIButton(
            configuration: configuration,
            primaryAction: UIAction { [weak self] _ in
                print("кнопка нажата")
                self?.onMyAddressButtonTap?()
            })
        
        
        return button
    }()
    
    
    private lazy var myAddressButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        
        configuration.title = "Мои адреса"
        configuration.image = UIImage(systemName: "mappin")
        configuration.imagePadding = 6
        
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [weak self] _ in
            self?.onMyAddressButtonTap?()
        }
        )
        
        return button
    }()
    
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        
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


extension AddressHeaderView {
    
    func setupViews() {
        addSubview(stackView)
        
        
        stackView.addArrangedSubview(countryButton)
        stackView.addArrangedSubview(myAddressButton)
    }
    
    func setupConstraints() {
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        countryButton.snp.makeConstraints { make in
            make.height.equalTo(36)
        }

        myAddressButton.snp.makeConstraints { make in
            make.height.equalTo(36)
        }
    }
}
