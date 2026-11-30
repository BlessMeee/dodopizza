import UIKit
import SnapKit

class DetailProductViewController: UIViewController {
    
    var onProductAdded: (() -> Void)?
    
    private let productService = ProductService()
    
    
    private var products: [Product] = []

    
    private var promo: Promo?
    private var product: Product?
    private var component: ExtraComponent?
    
    private var selectedSize = ""
    private var selectedDough = ""
    
    
    
    lazy var addButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Добавить в корзину"
        configuration.cornerStyle = .capsule
        configuration.baseBackgroundColor = .systemOrange
        configuration.baseForegroundColor = .white
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [weak self] _ in
            self?.addToCart()
        }
        )
        
        return button
    }()
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        
        
        tableView.register(ProductDiscription.self, forCellReuseIdentifier: ProductDiscription.reuseId)
        
        tableView.register(ProductOptionsCell.self, forCellReuseIdentifier: ProductOptionsCell.reuseId)
        
        tableView.register(ExtraComponentsCell.self, forCellReuseIdentifier: ExtraComponentsCell.reuseId)
        
        tableView.register(EmptyCell.self, forCellReuseIdentifier: EmptyCell.reuseId)
        
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
        fetchData()
    }
    
    func setupViews() {
        view.backgroundColor = .white
        view.addSubview(tableView)
        view.addSubview(addButton)
    }
    
    func setupConstraints() {
        addButton.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.height.equalTo(50)
        }

        tableView.snp.makeConstraints { make in
            make.top.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(addButton.snp.top).offset(-12)
        }
    }
    
    func update(_ promo: Promo) {
        self.promo = promo
    }
    
    func update(_ product: Product) {
        self.product = product
        selectedSize = product.options?.first?.values.first ?? ""
        selectedDough = product.options?.dropFirst().first?.values.first ?? ""
    }
    
    func update(_ component: ExtraComponent) {
        self.component = component
    }
    
    func fetchData() {
        //products = productService.fetchProducts()
        
        productService.fetchProducts { result in
            
            switch result {
            case .success(let products):
                self.products = products
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Ошибка загрузки товаров: \(error)")
            }
        }
        
        
        tableView.reloadData()
    }
    
    func addToCart() {
        guard let product = product else { return }
        
        let item = CartItem(
            product: product,
            size: selectedSize,
            dough: selectedDough,
            quantity: 1
        )
        CartManager.shared.addProduct(item)
        
        onProductAdded?()
        
        dismiss(animated: true)
    }
    
    
}

extension DetailProductViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3 + (product?.options?.count ?? 0)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductDiscription.reuseId , for: indexPath) as! ProductDiscription
            if let product = product {
                cell.update(product)
            }
            return cell
            
            
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductOptionsCell.reuseId, for: indexPath) as! ProductOptionsCell
            if let product = product, let option = product.options?.first {
                    cell.update(option)
                
                
                cell.onSelected = { [weak self] value in
                    self?.selectedSize = value
                }
            }
            return cell
            
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductOptionsCell.reuseId, for: indexPath) as! ProductOptionsCell
            if let product = product, let options = product.options {

                if options.count > 1 {
                    cell.update(options[1])
                    cell.onSelected = { [weak self] value in
                        self?.selectedDough = value
                    }
                } else {
                    return EmptyCell()
                }
                
            }
            return cell
        
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: ExtraComponentsCell.reuseId, for: indexPath) as! ExtraComponentsCell
            if let product = product, let toppings = product.toppings {
                cell.update(toppings)
                
                if toppings.isEmpty {
                    return EmptyCell()
                }
            }
           
            return cell
            
            
            
        default:
            return UITableViewCell()
        }
    }
    
    
    
    
    
}

