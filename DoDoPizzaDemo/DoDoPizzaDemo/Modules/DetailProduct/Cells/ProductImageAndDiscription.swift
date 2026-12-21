import UIKit
import SnapKit

final class ProductDiscription: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "ProductDiscription"
    
    // MARK: - UI Components
    //1
    private let productImage: UIImageView = {
        let productImage = UIImageView()
        productImage.contentMode = .scaleAspectFit
        return productImage
    }()
    //2
    private let productName: UILabel = {
        let productName = UILabel()
        productName.font = .boldSystemFont(ofSize: 26)
        productName.numberOfLines = 0
        return productName
    }()
    //3
    private let productDiscription: UILabel = {
        let productDiscription = UILabel()
        productDiscription.font = .systemFont(ofSize: 13)
        productDiscription.numberOfLines = 0
        productDiscription.textColor = .darkGray
        return productDiscription
    }()
    
    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    
    // MARK: - Update UI
extension ProductDiscription {
    func update(_ product: Product) {
        productImage.image = UIImage(named: product.image)
        productName.text = product.name
        productDiscription.text = product.detail
    }
}
    // MARK: - Layout
extension ProductDiscription {
//1
    private func setupViews() {
        contentView.addSubview(productImage)
        contentView.addSubview(productName)
        contentView.addSubview(productDiscription)
        
    }
//2
    private func setupConstraints() {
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
}


