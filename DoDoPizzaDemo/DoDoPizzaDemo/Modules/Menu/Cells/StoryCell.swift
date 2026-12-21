import UIKit
import SnapKit

final class StoryCell: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "StoryCell"
    private var stories: [Story] = []
    
    // MARK: - Callbacks
    var onStorySelected: (Story)->() = { _ in }
    
    // MARK: - UI Components
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 95, height: 125)
        layout.minimumLineSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(StoryCollectionCell.self, forCellWithReuseIdentifier: StoryCollectionCell.reuseId)
        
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
extension StoryCell {
    func update (_ stories: [Story]) {
        self.stories = stories
        collectionView.reloadData()
    }
}

    // MARK: - Layout
extension StoryCell {
    //1
    private func setupViews() {
        contentView.addSubview(collectionView)
    }
    //2
    private func setupConstraints() {
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
            make.height.equalTo(145)
        }
    }
}
    // MARK: - CollectionView Delegate & DataSource
extension StoryCell: UICollectionViewDelegate, UICollectionViewDataSource {
    //1
    func collectionView (_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return stories.count
    }
    //2
        func collectionView (_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: StoryCollectionCell.reuseId, for: indexPath) as! StoryCollectionCell
        cell.update(stories[indexPath.item])
        return cell
    }
    //3
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let index = indexPath.item
        let story = stories[index]
        onStorySelected(story)
    }
}


