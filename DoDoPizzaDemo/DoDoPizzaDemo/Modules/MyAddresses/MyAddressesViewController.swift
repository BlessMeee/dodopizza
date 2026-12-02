import UIKit
import SnapKit

class MyAddressesViewController: UIViewController {
    
    
    private lazy var closeButton: UIButton = {
        var configuration = UIButton.Configuration.gray()
        configuration.image = UIImage(systemName: "chevron.left")
        configuration.baseForegroundColor = .black
        configuration.cornerStyle = .capsule
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [weak self]  _ in
            self?.dismiss(animated: true)
            })
        return button
        }()
    
    lazy var tebleView: UITableView = {
        let tableView = UITableView()
        tableView.dataSource = self
        tableView.delegate = self
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
    }
    
    func setupViews() {
        view.addSubview(closeButton)
    }
    
    func setupConstraints() {
        closeButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(32)
            make.left.equalTo(view.safeAreaLayoutGuide).offset(12)
            make.height.width.equalTo(40)
            }
    }
    
    
}


extension MyAddressesViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return UITableViewCell()
    }
    
    
}
