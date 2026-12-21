import UIKit
import SnapKit


final class StoryCollectionCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseId = "StoryCollection"
    
    // MARK: - UI Components
    private let storyImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupViews()
        setupConstraints()
        setupStyle()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

    // MARK: - Update UI
extension StoryCollectionCell {
    func update(_ story: Story) {
        storyImageView.image = UIImage(named: story.image)
    }
}
    // MARK: - Layout
extension StoryCollectionCell {
    private func setupViews() {
        contentView.addSubview(storyImageView)
    }
    
    private func setupConstraints() {
        storyImageView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
        }
    }
    
    private func setupStyle(){
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.15
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowRadius = 8
        layer.masksToBounds = false
    }
}

