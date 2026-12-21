
import UIKit
import SnapKit

final class CategoryCell: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "CategoryCell"
    private var categories: [Category] = []
    // MARK: - Callbacks
    var onCategorySelected : (Category)->() = { _ in }
    // MARK: - UI Components
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 100, height: 45)
        layout.minimumLineSpacing = 10
        layout.sectionInset = UIEdgeInsets(
            top: 5, left: 16, bottom: 5, right: 16
        )
        
        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        
        collectionView.showsHorizontalScrollIndicator = true
        collectionView.scrollIndicatorInsets = UIEdgeInsets (top: 0, left: 0, bottom: -5, right: 0)
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        
        collectionView.register(
            CategoryCollectionCell.self,
            forCellWithReuseIdentifier: CategoryCollectionCell.reuseId
        )
        
        return collectionView
    }()
    // MARK: - Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
    
    // MARK: - Update UI
extension CategoryCell {
    func update(_ categories: [Category]) {
        self.categories = categories
        collectionView.reloadData()
    }
}
    // MARK: - Layout
extension CategoryCell {
    private func setupViews() {
        selectionStyle = .none
        contentView.addSubview(collectionView)
    }
    
    private func setupConstraints() {
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
            make.height.equalTo(55)
        }
    }
}
    // MARK: - CollectionView Delegate & DataSource
extension CategoryCell: UICollectionViewDelegate, UICollectionViewDataSource {
//1
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let index = indexPath.item
        let category = categories[index]
        onCategorySelected(category)
    }
//2
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return categories.count
    }
//3
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CategoryCollectionCell.reuseId,
            for: indexPath
        ) as! CategoryCollectionCell

        cell.update(categories[indexPath.item])
        return cell
    }
}
