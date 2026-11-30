import UIKit
import SnapKit

class ProductOptionCollectionCell: UICollectionViewCell {
    static let reuseId = "ProductOptionCollectionCell"
    
    
    var nameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .boldSystemFont(ofSize: 14)
        label.textColor = .black
        label.backgroundColor = .systemGray6
        label.layer.cornerRadius = 12
        label.clipsToBounds = true
        return label
    }()
    
    override init(frame: CGRect) {
        super .init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupViews() {
        contentView.addSubview(nameLabel)
    }
    
    func setupConstraints() {
        nameLabel.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
        }
    }
    
    func update(_ value: String) {
        nameLabel.text = value
    }
    
    func update(isSelected: Bool) {
        nameLabel.backgroundColor = isSelected ? .white : .systemGray6
    }
    
    
}

