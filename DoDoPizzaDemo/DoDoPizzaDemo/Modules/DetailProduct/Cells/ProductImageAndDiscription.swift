import UIKit
import SnapKit

class ProductDiscription: UITableViewCell {
    
     static let reuseId = "ProductDiscription"
 //Промо параметры:
    var promoImage: UIImageView = {
        let promoImage = UIImageView()
        promoImage.contentMode = .scaleAspectFit
        return promoImage
    }()
    
    var promoName: UILabel = {
        let promoName = UILabel()
        promoName.font = .boldSystemFont(ofSize: 26)
        promoName.numberOfLines = 0
        return promoName
    }()
    
    var promoDiscription: UILabel = {
        let promoDiscription = UILabel()
        promoDiscription.font = .systemFont(ofSize: 13)
        promoDiscription.numberOfLines = 0
        promoDiscription.textColor = .darkGray
        return promoDiscription
    }()
    
    
    
    
// Продукт параметры:
    var productImage: UIImageView = {
        let productImage = UIImageView()
        productImage.contentMode = .scaleAspectFit
        return productImage
    }()
    
    var productName: UILabel = {
        let productName = UILabel()
        productName.font = .boldSystemFont(ofSize: 26)
        productName.numberOfLines = 0
        return productName
    }()
    
    var productDiscription: UILabel = {
        let productDiscription = UILabel()
        productDiscription.font = .systemFont(ofSize: 13)
        productDiscription.numberOfLines = 0
        productDiscription.textColor = .darkGray
        return productDiscription
    }()
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupViews()
        setupConstraints()
    }
    
    
    
    
    
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupViews() {
        contentView.addSubview(productImage)
        contentView.addSubview(productName)
        contentView.addSubview(productDiscription)
        
    }
    
    func setupConstraints() {
        productImage.snp.makeConstraints  { make in
            make.top.equalToSuperview().offset(15)
            make.leading.trailing.equalToSuperview().inset(16)
            make.height.equalTo(productImage.snp.width)
            }
        
        productName.snp.makeConstraints { make in
            make.top.equalTo(productImage.snp.bottom).offset(16)
            make.leading.equalToSuperview().offset(8)
        }
        
        productDiscription.snp.makeConstraints { make in
            make.top.equalTo(productName.snp.bottom).offset(6)
            make.leading.equalToSuperview().offset(8)
            make.bottom.equalToSuperview().inset(20)
        }
        
    }
    
    func update(_ product: Product) {
        productImage.image = UIImage(named: product.image)
        productName.text = product.name
        productDiscription.text = product.detail
    }
    
    
}

