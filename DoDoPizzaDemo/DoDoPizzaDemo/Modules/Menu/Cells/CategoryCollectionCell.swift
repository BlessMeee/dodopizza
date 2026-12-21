
import UIKit
import SnapKit

final class CategoryCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "CategoryCollectionCell"
    
    // MARK: - UI Components
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .black
        label.backgroundColor = .systemGray6
        label.layer.cornerRadius = 12
        label.clipsToBounds = true
        return label
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

    // MARK: - Update UI
extension CategoryCollectionCell {
    func update(_ category: Category) {
        nameLabel.text = category.name
    }
}
    // MARK: - Layout
extension CategoryCollectionCell {
        private func setupViews() {
            contentView.addSubview(nameLabel)
        }
        
        private func setupConstraints() {
            nameLabel.snp.makeConstraints { make in
                make.edges.equalTo(contentView)
            }
        }
}

