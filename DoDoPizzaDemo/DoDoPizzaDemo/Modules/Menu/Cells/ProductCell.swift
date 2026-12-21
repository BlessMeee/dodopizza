
import UIKit
import SnapKit

final class ProductCell: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "ProductCell"
    
    // MARK: - UI Components
    //1
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    //2
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        label.numberOfLines = 0
        return label
    }()
    //3
    private let detailLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .darkGray
        label.numberOfLines = 0
        return label
    }()
    //4
    private let priceButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitleColor(.systemOrange, for: .normal)
        button.backgroundColor = .systemOrange.withAlphaComponent(0.1)
        button.layer.cornerRadius = 12
        return button
    }()
    //5
    private let verticalStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        return stack
    }()
    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    
// MARK: - Update UI
extension ProductCell {
    func update(_ product: Product) {
        nameLabel.text = product.name
        detailLabel.text = product.detail
        productImageView.image = UIImage(named: product.image)
        priceButton.setTitle("от \(product.price) ₽", for: .normal)
    }
}
    
    // MARK: - Layout
extension ProductCell {
    private func setupViews() {
        selectionStyle = .none
        contentView.addSubview(productImageView)
        contentView.addSubview(verticalStackView)

        verticalStackView.addArrangedSubview(nameLabel)
        verticalStackView.addArrangedSubview(detailLabel)
        verticalStackView.addArrangedSubview(priceButton)
    }

    private func setupConstraints() {
        productImageView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.top.equalToSuperview().offset(16)
            make.width.height.equalTo(130)
        }

        verticalStackView.snp.makeConstraints { make in
            make.leading.equalTo(productImageView.snp.trailing).offset(12)
            make.trailing.equalToSuperview().inset(16)
            make.top.equalToSuperview().offset(16)
            make.bottom.lessThanOrEqualToSuperview().inset(16)
        }

        priceButton.snp.makeConstraints { make in
            make.height.equalTo(36)
            make.width.greaterThanOrEqualTo(100)
        }
    }

}
    

