import UIKit
import SnapKit

final class ProductOptionsCell: UITableViewCell {
    
    // MARK: - Properties
    static let reuseId = "ProductOptionsCell"
    private var values: [String] = []
    private var selectedIndex = 0
    
    // MARK: - Callbacks
    var onSelected: ((String) -> Void)?
    
    // MARK: - UI Components
    //1
    private let selectedItem: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 18
        view.isUserInteractionEnabled = false
        return view
    }()
    //2
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        layout.sectionInset = .zero
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(ProductOptionCollectionCell.self, forCellWithReuseIdentifier: ProductOptionCollectionCell.reuseId)
        
        collectionView.backgroundColor = .systemGray6
        collectionView.layer.cornerRadius = 20
        collectionView.clipsToBounds = true
        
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
extension ProductOptionsCell {
    func update(_ option: ProductOption) {
        values = option.values
        selectedIndex = 0
        collectionView.reloadData()
    }
}

    // MARK: - Layout
extension ProductOptionsCell {
    //1
    private func setupViews() {
        contentView.addSubview(collectionView)
        contentView.addSubview(selectedItem)
    }
    //2
    private func setupConstraints() {
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
            make.height.equalTo(40)
        }
    }
}

    // MARK: - CollectionView Delegate & DataSource
extension ProductOptionsCell: UICollectionViewDelegate, UICollectionViewDataSource,  UICollectionViewDelegateFlowLayout  {
    //1
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return values.count
    }
    //2
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ProductOptionCollectionCell.reuseId, for: indexPath) as! ProductOptionCollectionCell
        cell.update(values[indexPath.item])
        cell.update(isSelected: indexPath.item == selectedIndex)
        return cell
    }
    //3
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let count = values.count
        guard count > 0 else {
            return .zero
        }
        let width = collectionView.bounds.width / CGFloat(count)
        return CGSize(width: width, height: 36)
    }
    //4
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.item
        collectionView.reloadData()
        onSelected?(values[indexPath.item])
    }
}
