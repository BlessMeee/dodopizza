import UIKit
import SnapKit

final class EmptyCell: UITableViewCell {
    // MARK: - Properties
    static let reuseId = "EmptyCell"
    // MARK: - UI Components
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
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
    
    // MARK: - Layout

extension EmptyCell {
    //1
    private func setupViews() {
        contentView.addSubview(containerView)
    }
    //2
    private func setupConstraints() {
        containerView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
            make.height.equalTo(1)
        }
    }
}
