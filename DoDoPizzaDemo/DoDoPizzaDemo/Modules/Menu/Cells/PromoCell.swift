
import UIKit
import SnapKit

final class PromoCell: UITableViewCell {
    
    static let reuseId = "PromoCell"
    
    var onPromoSelected:  (Promo)->() = { _ in }
    
    private lazy var oftenOrderLabel: UILabel = {
        let nameLabel = UILabel()
        nameLabel.text = "Часто заказывают"
        nameLabel.font = .boldSystemFont(ofSize: 18)
        nameLabel.textColor = .black
        return nameLabel
    }()


    private var promos: [Promo] = []

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 220, height: 100)
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(
            top: 10, left: 16, bottom: 10, right: 16
        )

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.showsHorizontalScrollIndicator = false
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self

        collectionView.register(
            PromoCollectionCell.self,
            forCellWithReuseIdentifier: PromoCollectionCell.reuseId
        )

        return collectionView
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupViews() {
        selectionStyle = .none
        contentView.addSubview(oftenOrderLabel)
        contentView.addSubview(collectionView)
        
    }

    private func setupConstraints() {
        oftenOrderLabel.snp.makeConstraints { make in
            make.top.right.equalTo(contentView)
            make.left.equalTo(contentView).inset(16)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(oftenOrderLabel.snp.bottom)
            make.left.right.bottom.equalTo(contentView)
            make.height.equalTo(140)
        }
        
    }

    func update(_ promos: [Promo]) {
        self.promos = promos
        collectionView.reloadData()
    }
}

extension PromoCell: UICollectionViewDelegate, UICollectionViewDataSource {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return promos.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: PromoCollectionCell.reuseId,
            for: indexPath
        ) as! PromoCollectionCell

        cell.update(promos[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let index = indexPath.item
        
        let promo = promos[index]
        
        onPromoSelected(promo)
    }
}
