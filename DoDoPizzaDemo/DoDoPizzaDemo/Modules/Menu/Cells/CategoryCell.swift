
import UIKit
import SnapKit

final class CategoryCell: UITableViewCell {

    static let reuseId = "CategoryCell"
    
    var onCategorySelected : (Category)->() = { _ in }

    private var categories: [Category] = []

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
        contentView.addSubview(collectionView)
    }

    private func setupConstraints() {
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
            make.height.equalTo(55)
        }
    }

    func update(_ categories: [Category]) {
        self.categories = categories
        collectionView.reloadData()
    }
}

extension CategoryCell: UICollectionViewDelegate, UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let index = indexPath.item
        let category = categories[index]
        onCategorySelected(category)
    }
    
    
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return categories.count
    }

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
