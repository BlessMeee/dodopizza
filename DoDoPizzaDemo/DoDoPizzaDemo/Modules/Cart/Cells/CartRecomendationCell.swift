import UIKit
import SnapKit

final class CartRecomendationCell: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "CartRecomendationCell"
    private var recomendations: [Product] = []
    
    // MARK: - Callbacks
    var onProductSelected: ((Product) -> Void)?
    
    // MARK: - UI Components
    //1
    private let suggetion: UILabel = {
        let label = UILabel()
        label.text = "Добавить к заказу?"
        label.font = .boldSystemFont(ofSize: 18)
        return label
    }()
    //2
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 110, height: 190)
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(
            top: 0,
            left: 16,
            bottom: 0,
            right: 16
        )
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.backgroundColor = .systemGray6
        
        collectionView.register(CartRecomendationCollectionCell.self, forCellWithReuseIdentifier: CartRecomendationCollectionCell.reuseId)
        
        
        return collectionView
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
extension CartRecomendationCell {
    func update(_ recomendations: [Product]) {
        self.recomendations = recomendations
        collectionView.reloadData()
    }
}

    // MARK: - Layout
extension CartRecomendationCell {
    //1
    private func setupViews() {
        backgroundColor = .systemGray6
        contentView.backgroundColor = .systemGray6
        contentView.addSubview(collectionView)
        contentView.addSubview(suggetion)
    }
    //2
    private func setupConstraints() {
        suggetion.snp.makeConstraints { make in
            make.top.left.equalTo(contentView).offset(16)
        }
        
        collectionView.snp.makeConstraints { make in
             make.top.equalTo(suggetion.snp.bottom).offset(12)
             make.left.right.equalTo(contentView)
             make.bottom.equalTo(contentView).inset(16)
         }
    }
}
//MARK: - CollectionView Delegate & DataSource
extension CartRecomendationCell: UICollectionViewDelegate, UICollectionViewDataSource {
    //1
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return recomendations.count
    }
    //2
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CartRecomendationCollectionCell.reuseId, for: indexPath) as! CartRecomendationCollectionCell
        let product = recomendations[indexPath.item]
        cell.update(product)
        
        return cell
    }
    //3
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let product = recomendations[indexPath.item]
        onProductSelected?(product)
    }
}

