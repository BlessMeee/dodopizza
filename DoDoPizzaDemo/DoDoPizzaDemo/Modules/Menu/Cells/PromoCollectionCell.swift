
import UIKit
import SnapKit

final class PromoCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "PromoCollectionCell"
    
    // MARK: - UI Components
    private let nameLabel: UILabel = {
        let nameLabel = UILabel()
        nameLabel.text = "Пепперони фреш"
        nameLabel.font = .boldSystemFont(ofSize: 14)
        return nameLabel
    }()
    
    private let priceLabel: UILabel = {
        let priceLabel = UILabel()
        priceLabel.text = "от 569 р"
        priceLabel.textColor = .lightGray
        return priceLabel
    }()
    
    private let promoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        //imageView.backgroundColor = .systemGray5
        return imageView
    }()
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
        setupStyle()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

    // MARK: - Update UI
extension PromoCollectionCell {
    func update(_ promo: Promo) {
        promoImageView.image = UIImage(named: promo.image)
    }
}

    // MARK: - Layout
extension PromoCollectionCell {
    private func setupViews() {
        contentView.addSubview(promoImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(priceLabel)
    }
    
    private func setupStyle() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.15
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowRadius = 6
        layer.masksToBounds = false
        
    }
    
    private func setupConstraints() {
        promoImageView.snp.makeConstraints { make in
            make.top.left.bottom.equalTo(contentView)
            make.height.width.equalTo(90)
        }
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(contentView).inset(16)
            make.right.equalTo(contentView)
            make.left.equalTo(promoImageView.snp.right)
        }
        priceLabel.snp.makeConstraints { make in
            make.right.equalTo(contentView).inset(10)
            make.top.equalTo(nameLabel.snp.bottom).offset(10)
            make.left.equalTo(promoImageView.snp.right)
        }
    }
}
