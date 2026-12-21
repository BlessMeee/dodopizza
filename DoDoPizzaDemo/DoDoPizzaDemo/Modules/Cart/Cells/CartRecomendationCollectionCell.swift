import UIKit
import SnapKit

final class CartRecomendationCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "CartRecomendationCollectionCell"
    
    // MARK: - UI Components
    //1
    private let productImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        return image
    }()
    //2
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 13)
        label.numberOfLines = 2
        return label
    }()
    //3
    private let detailLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 11)
        label.textColor = .systemGray
        label.numberOfLines = 1
        return label
    }()
    //4
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 15)
        return label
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
extension CartRecomendationCollectionCell {
        func update(_ product: Product) {
            productImage.image = UIImage(named: product.image)
            nameLabel.text = product.name
            detailLabel.text = product.options?.first?.values.first
            priceLabel.text = "\(product.price) р"
        }
}
    // MARK: - Layout
extension CartRecomendationCollectionCell {
    private func setupViews() {
        contentView.layer.cornerRadius = 12
        contentView.backgroundColor = .white
        contentView.layer.masksToBounds = true
        contentView.addSubview(productImage)
        contentView.addSubview(nameLabel)
        contentView.addSubview(detailLabel)
        contentView.addSubview(priceLabel)
    }
    
    private func setupConstraints() {

        productImage.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(8)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(85)
        }

        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(productImage.snp.bottom).offset(8)
            make.left.right.equalToSuperview().inset(8)
        }

        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(4)
            make.left.right.equalToSuperview().inset(8)
        }

        priceLabel.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(8)
            make.bottom.equalToSuperview().inset(10)
        }
    }
}
    

