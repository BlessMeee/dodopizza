import UIKit
import SnapKit

class CartSummaryCell: UITableViewCell {
    
    static let reuseId = "CartSummaryCell"
    
    var onPromoTap: (() -> Void)?
    
    private lazy var promoButton: UIButton = {
        
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Ввести промокод"
        configuration.baseBackgroundColor = .systemGray6
        configuration.baseForegroundColor = .black
        configuration.cornerStyle = .capsule
        
        let button = UIButton(configuration: configuration)
        button.addTarget(self, action: #selector(promoButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    private let totalTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()

    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let dodocoinsTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Додокоины"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()

    private let dodocoinsValueLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupViews()
        setupConstraints()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupViews() {

        contentView.addSubview(promoButton)
        contentView.addSubview(totalTitleLabel)
        contentView.addSubview(totalPriceLabel)
        contentView.addSubview(dodocoinsTitleLabel)
        contentView.addSubview(dodocoinsValueLabel)
    }
    
    func setupConstraints() {
        promoButton.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(30)
            make.left.right.equalTo(contentView).inset(16)
            make.height.equalTo(48)
        }
        
        
        totalTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(promoButton.snp.bottom).offset(24)
            make.left.equalToSuperview().offset(16)
            make.right.lessThanOrEqualTo(totalPriceLabel.snp.left).offset(-8)
        }

        totalPriceLabel.snp.makeConstraints { make in
            make.centerY.equalTo(totalTitleLabel)
            make.right.equalToSuperview().inset(16)
        }
        
        dodocoinsTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(totalTitleLabel.snp.bottom).offset(12)
            make.left.equalToSuperview().offset(16)
            make.right.lessThanOrEqualTo(dodocoinsValueLabel.snp.left).offset(-8)
            make.bottom.equalToSuperview().inset(24)
        }

        dodocoinsValueLabel.snp.makeConstraints { make in
            make.centerY.equalTo(dodocoinsTitleLabel)
            make.right.equalToSuperview().inset(16)
        }
    }
    
    func update(count: Int, price: Int) {
        totalTitleLabel.text = "\(count) товара на сумму"
        totalPriceLabel.text = "\(price.formatted()) р"
        let dodocoins = price * 5 / 100
        dodocoinsValueLabel.text = "+\(dodocoins) ₽"
    }
    
    @objc private func promoButtonTapped() {
        onPromoTap?()
    }
    
    
}



