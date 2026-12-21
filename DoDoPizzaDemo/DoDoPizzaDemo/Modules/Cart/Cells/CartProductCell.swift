import UIKit
import SnapKit

final class CartProductCell: UITableViewCell {
    //MARK: - Properties
    static let reuseId = "CartProductCell"
    private var item: CartItem?
    
    //MARK: - Callbacks
    var onQuantityChanged: ((Int) -> Void)?
    var onDeleteTap: (CartItem)->() = { _ in }
    
    //MARK: - UI Components
    //1
    private lazy var deleteButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.image = UIImage(systemName: "xmark")
        config.cornerStyle = .capsule
        config.baseBackgroundColor = .clear
        config.baseForegroundColor = .black
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: 10,
            weight: .semibold
        )
        
        let button = UIButton(
            configuration: config,
            primaryAction: UIAction { [weak self] _ in
                guard let self = self, let item = self.item else { return }
                
                self.onDeleteTap(item)
            })
        return button
    }()
    //2
    private let stepperView: CustomStepper = {
        let stepper = CustomStepper()
        stepper.backgroundColor = .systemGray6
        stepper.layer.cornerRadius = 18
        stepper.clipsToBounds = true
        return stepper
    }()
    //3
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()
    //4
    private let productName: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    //5
    private let productDetail: UILabel = {
        let label = UILabel()
        label.textColor = .lightGray
        label.numberOfLines = 0
        return label
    }()
    //6
    private let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray5
        return view
    }()
    //7
    private let productPrice: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        return label
    }()
    //8
    private let spacingView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        return view
    }()
    //MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
        setupStepper()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    //MARK: - Event Handler
extension CartProductCell {
    //1
    @objc private func stepperChangedValueAction(sender: CustomStepper) {
        onQuantityChanged?(sender.currentValue)
    }
}

//MARK: - Update UI
extension CartProductCell {
    //1
    func update(_ item: CartItem) {
        self.item = item
        productName.text = item.product.name
        productImageView.image = UIImage(named: item.product.image)
        productDetail.text = "\(item.size), \(item.dough)"
        productPrice.text = "\(item.product.price * item.quantity) ₽"
        stepperView.currentValue = item.quantity
    }
}
//MARK: - Observers
extension CartProductCell {
    //1
    private func setupStepper() {
        stepperView.addTarget(self, action: #selector(stepperChangedValueAction), for: .valueChanged)
    }
}
//MARK: - Layout
extension CartProductCell {
    //1
    private func setupViews() {
        contentView.backgroundColor = .white
        contentView.addSubview(productImageView)
        contentView.addSubview(productName)
        contentView.addSubview(productDetail)
        contentView.addSubview(separatorView)
        contentView.addSubview(stepperView)
        contentView.addSubview(productPrice)
        contentView.addSubview(spacingView)
        contentView.addSubview(deleteButton)
    }
    //2
    private func setupConstraints() {
        
        productImageView.snp.makeConstraints { make in
            make.left.equalTo(contentView).offset(16)
            make.top.equalTo(contentView).offset(16)
            make.height.width.equalTo(70)
        }
        
        productName.snp.makeConstraints { make in
            make.left.equalTo(productImageView.snp.right).offset(16)
            make.right.equalTo(contentView).inset(16)
            make.top.equalTo(contentView).offset(24)
        }
        
        productDetail.snp.makeConstraints { make in
            make.left.equalTo(productName)
            make.top.equalTo(productName.snp.bottom).offset(8)
            make.right.lessThanOrEqualTo(contentView).inset(16)
        }
        
        separatorView.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(100)
            make.left.right.equalTo(contentView).inset(16)
            make.height.equalTo(1)
        }
        
        stepperView.snp.makeConstraints { make in
            make.top.equalTo(separatorView.snp.bottom).offset(16)
            make.right.equalTo(contentView).inset(16)
            make.width.equalTo(120)
            make.height.equalTo(36)
        }
        
        productPrice.snp.makeConstraints { make in
            make.top.equalTo(separatorView.snp.bottom).offset(16)
            make.left.equalTo(contentView).offset(16)
        }
        
        spacingView.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.height.equalTo(8)
        }
        
        deleteButton.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(16)
            make.right.equalTo(contentView).inset(16)
            make.height.width.equalTo(32)
        }
    }
}







