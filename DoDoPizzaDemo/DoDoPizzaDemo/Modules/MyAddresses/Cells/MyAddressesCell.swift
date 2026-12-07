import UIKit
import SnapKit

class MyAddressesCell: UITableViewCell {
    
    static let reuseId = "MyAddressesCell"
    
    var typeImageView: UIImageView = {
        var imageView = UIImageView()
        imageView.backgroundColor = .systemGray6
        imageView.tintColor = .black
        imageView.contentMode = .center
        imageView.layer.cornerRadius = 21
        imageView.clipsToBounds = true
        
        return imageView
    }()
    
    var typeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .black
        label.numberOfLines = 1
        return label
    }()
    
    var addressLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        
        return label
    }()
    
    private lazy var textStackView = {
        let stack = UIStackView(arrangedSubviews: [typeLabel, addressLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .fill
        stack.distribution = .fill
        
        return stack
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
        selectionStyle = .none
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension MyAddressesCell {
    
    func setupViews() {
        contentView.addSubview(typeImageView)
        contentView.addSubview(textStackView)
    }
    
    func setupConstraints() {
        typeImageView.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(12)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(42)
        }
        
        textStackView.snp.makeConstraints { make in
            make.left.equalTo(typeImageView.snp.right).offset(12)
            make.centerY.equalToSuperview()
            make.trailing.equalToSuperview().inset(48)
            }
    }
}

extension MyAddressesCell {
    
    func configure (with address: Address) {
        typeImageView.image = UIImage(systemName: address.type.rawValue)
        
        typeLabel.text = address.type.title
        
        addressLabel.text = "\(address.street), \(address.house)"
    }
}

