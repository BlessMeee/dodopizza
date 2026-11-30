import UIKit
import SnapKit

class ExtraComponentsCell: UITableViewCell {
    
    
    
    static let reuseId = "ExtraComponentsCell"
    
    var components: [ExtraComponent] = []
    
    var suggestion: UILabel = {
        let label = UILabel()
        label.text = "Добавить по вкусу"
        label.font = .boldSystemFont(ofSize: 16)
        return label
    }()
    
    lazy var collectionView: UICollectionView = {
       let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(ExtraComponentCollectionCell.self, forCellWithReuseIdentifier: ExtraComponentCollectionCell.reuseId)
        
        
        
        return collectionView
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
        
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
    func setupViews() {
        contentView.addSubview(collectionView)
        contentView.addSubview(suggestion)
    }
    
    func setupConstraints() {
        
        suggestion.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(8)
            make.top.equalTo(contentView).offset(20)
        }
        
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(suggestion.snp.bottom)
            make.left.right.bottom.equalTo(contentView)
            make.height.equalTo(404)
        }
        
    }
    
    func update(_ components: [ExtraComponent]) {
        self.components = components
        collectionView.reloadData()
    }
    
}


extension ExtraComponentsCell: UICollectionViewDataSource, UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return components.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ExtraComponentCollectionCell.reuseId, for: indexPath) as! ExtraComponentCollectionCell
        cell.update(components[indexPath.item])
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 8
        let horizontalInset: CGFloat = 8
        
        let width = (collectionView.bounds.width - horizontalInset * 2 - spacing * 2) / 3
        return CGSize(width: floor(width), height: 190)
    }
    
}
