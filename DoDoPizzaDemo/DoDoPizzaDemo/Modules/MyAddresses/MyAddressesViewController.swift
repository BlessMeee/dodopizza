import UIKit
import SnapKit

class MyAddressesViewController: UIViewController {
    
    private let myAddressesService = MyAddressesService()
    private var addresses: [Address] = []
    var onAddressSelected: ((Address) -> Void)?
    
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
    
    private lazy var changeButton: UIButton = {
        var configuration = UIButton.Configuration.plain()
        configuration.title = "Изменить"
        configuration.baseForegroundColor = .systemOrange
        configuration.cornerStyle = .capsule

        let button = UIButton(configuration: configuration, primaryAction: UIAction { [weak self] _ in
            self?.toggleEditingMode() })
        
        return button
    }()
    
    private let myAddressesLabel: UILabel = {
        let label = UILabel()
        label.text = "Мои адреса"
        label.font = .boldSystemFont(ofSize: 32)
        return label
    }()
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 72
        
        tableView.register(MyAddressesCell.self, forCellReuseIdentifier: MyAddressesCell.reuseId)
        
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super .viewWillAppear(animated)
        loadAddresses()
    }
    
    func setupViews() {
        view.addSubview(closeButton)
        view.addSubview(changeButton)
        view.addSubview(myAddressesLabel)
        view.addSubview(tableView)
    }
    
    func setupConstraints() {
        closeButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(32)
            make.left.equalTo(view.safeAreaLayoutGuide).offset(12)
            make.height.width.equalTo(40)
            }
        
        changeButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(32)
            make.right.equalTo(view.safeAreaLayoutGuide).inset(12)
            }
        
        myAddressesLabel.snp.makeConstraints { make in
            make.top.equalTo(closeButton.snp.bottom).offset(32)
            make.left.equalTo(view.safeAreaLayoutGuide).offset(12)
            }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(myAddressesLabel.snp.bottom).offset(16)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
    
}


extension MyAddressesViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return addresses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MyAddressesCell.reuseId, for: indexPath) as! MyAddressesCell
        
        let address = addresses[indexPath.row]
        
        cell.configure(with: address)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else { return }
        
        let address = addresses[indexPath.row]
        
        do {
            try myAddressesService.deleteAddress(id: address.id)
            addresses.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        } catch {
            print("Ошибка удаления:", error)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard !tableView.isEditing else { return }
        
        let address = addresses[indexPath.row]
        
        onAddressSelected?(address)
        
        dismiss(animated: true)
    }
    
    
}

extension MyAddressesViewController {
    
    private func loadAddresses() {
        do {
            addresses = try myAddressesService.getAddresses()
            tableView.reloadData()
        } catch {
            print(error.localizedDescription)
        }
    }
}

extension MyAddressesViewController {
    
    private func toggleEditingMode() {
        tableView.setEditing(!tableView.isEditing, animated: true)
        
        changeButton.setTitle(tableView.isEditing ? "Готово" : "Изменить", for: .normal)
    }
}

