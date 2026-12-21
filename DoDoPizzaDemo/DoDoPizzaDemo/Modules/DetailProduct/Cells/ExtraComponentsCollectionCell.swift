import UIKit
import SnapKit

final class ExtraComponentCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "ExtraComponentCollectionCell"
    // MARK: - UI Components
    //1
    private let imageView: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        image.clipsToBounds = true
        image.layer.cornerRadius = 12
        return image
    }()
    //2
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 12)
        
        return label
    }()
    //3
    private let cost: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.numberOfLines = 0
        return label
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super .init(frame: frame)
        setupViews()
        setupConstraints()
        setupAppearance()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    // MARK: - Lifecycle
    
    // MARK: - Event Handler
    
    // MARK: - Update UI
extension ExtraComponentCollectionCell {
    func update(_ component: ExtraComponent) {
        imageView.image = UIImage(named: component.image)
        nameLabel.text = component.name
        cost.text = "\(component.cost) р"
    }
}
    // MARK: - Layout
extension ExtraComponentCollectionCell {
    private func setupViews() {
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(cost)
    }
    
    private func setupConstraints() {
        imageView.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(8)
            make.leading.trailing.equalToSuperview().inset(5)
            make.height.equalTo(105)
        }
        
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview().inset(4)
        }
        
        cost.snp.makeConstraints {make in
            make.leading.trailing.equalToSuperview().inset(4)
            make.bottom.equalToSuperview().inset(10)
        }
    }
    
    private func setupAppearance() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.12
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowRadius = 6
        layer.masksToBounds = false
    }
}
    


