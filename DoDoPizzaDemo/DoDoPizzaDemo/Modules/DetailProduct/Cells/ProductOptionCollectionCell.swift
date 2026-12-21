import UIKit
import SnapKit

final class ProductOptionCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "ProductOptionCollectionCell"
    
    // MARK: - UI Components
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .boldSystemFont(ofSize: 14)
        label.textColor = .black
        label.backgroundColor = .systemGray6
        label.layer.cornerRadius = 12
        label.clipsToBounds = true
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
extension ProductOptionCollectionCell {
    //1
    func update(_ value: String) {
        nameLabel.text = value
    }
    //2
    func update(isSelected: Bool) {
        nameLabel.backgroundColor = isSelected ? .white : .systemGray6
    }
}
    // MARK: - Layout
extension ProductOptionCollectionCell {
    private func setupViews() {
        contentView.addSubview(nameLabel)
    }
    
    private func setupConstraints() {
        nameLabel.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
        }
    }
}

