import UIKit
import SnapKit

//MARK: - Configurator
final class CartConfigurator {
    static func configure() -> CartViewController {
        let productService = di.productService
        let cartManager = di.cartManager
        let viewController = CartViewController(productService: productService,
                                                cartManager: cartManager)
        return viewController
    }
}

final class CartViewController: UIViewController {
    
    //MARK: - Dependencies
    
    private let productService: ProductServiceProtocol
    private let cartManager: CartManagerProtocol
    
    //MARK: - Properties
    private var products: [Product] = []
    private var recomendations: [Product] = []
    private var availableRecomendations: [Product] {
        recomendations.filter { product in
            !cartManager.products.contains { item in
                item.product.image == product.image
            }
        }
    }
    private var summarySection: Int {
        return availableRecomendations.isEmpty ? 1 : 2
    }
    
//MARK: - UI Components
//1
    private let promoInputView = PromoInputView()
//2
    private let countAndCostlabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        return label
    }()
//3
    private let getOrder: UIButton = {
        
        var configuration = UIButton.Configuration.filled()
        
        configuration.cornerStyle = .capsule
        configuration.baseBackgroundColor = .systemOrange
        configuration.baseForegroundColor = .white
        configuration.buttonSize = .large
        configuration.title = "К оформлению"
        
        let button = UIButton(
            configuration: configuration,
            primaryAction: UIAction { _ in
                print("Переход к оформлению заказа")
            }
        )
        
        button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        
        return button
    }()
//4
    private lazy var tableView: UITableView = {
        
        let tableView = UITableView()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .white
        tableView.separatorStyle = .none
        tableView.estimatedRowHeight = 180
        
        tableView.register(
            CartProductCell.self,
            forCellReuseIdentifier: CartProductCell.reuseId
        )
        
        tableView.register(
            CartRecomendationCell.self,
            forCellReuseIdentifier: CartRecomendationCell.reuseId
        )
        
        tableView.register(
            CartSummaryCell.self,
            forCellReuseIdentifier: CartSummaryCell.reuseId
        )
        
        return tableView
    }()
    
    //MARK: - Initialization
    init(productService: ProductServiceProtocol, cartManager: CartManagerProtocol){
        
        self.productService = productService
        self.cartManager = cartManager
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.accessibilityIdentifier = "cartScreen"
        
        setupViews()
        setupConstraints()
        fetchData()
        update()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        update()
    }
}

//MARK: - Event Handler
extension CartViewController {
//1
    private func showPromoInput() {
        promoInputView.isHidden = false
        promoInputView.activate()
    }
}
//MARK: - Update UI
extension CartViewController {
//1
    private func update() {
        let count = cartManager.totalCount
        let price = cartManager.totalPrice
        countAndCostlabel.text = "\(count) товара на \(price) р"
        getOrder.configuration?.title =
            "Оформить заказ на \(price.formatted()) р"
    }
}

//MARK: - Business Logic
extension CartViewController {
    private func fetchData() {
        
        // Загружаем товары.
        productService.fetchProducts { [weak self] result in
            
            guard let self = self else { return }
            
            switch result {
                
            case .success(let products):
                
                self.products = products
                self.tableView.reloadData()
                
            case .failure(let error):
                
                print("Ошибка загрузки товаров: \(error)")
            }
        }
        
        // Загружаем рекомендации.
        productService.fetchRecommendations { [weak self] result in
            
            guard let self = self else { return }
            
            switch result {
                
            case .success(let recommendations):
                
                self.recomendations = recommendations
                self.tableView.reloadData()
                
            case .failure(let error):
                
                print("Ошибка загрузки рекомендаций: \(error)")
            }
        }
    }
}
    //MARK: - Layout
extension CartViewController {
        //1
        private func setupViews() {
            view.backgroundColor = .white
            title = "Корзина"
            
            view.addSubview(tableView)
            view.addSubview(countAndCostlabel)
            view.addSubview(getOrder)
            view.addSubview(promoInputView)
            
            promoInputView.isHidden = true
        }
        //2
        private func setupConstraints() {
            
            countAndCostlabel.snp.makeConstraints { make in
                make.top.left.equalTo(view.safeAreaLayoutGuide).offset(16)
            }
            
            tableView.snp.makeConstraints { make in
                make.top.equalTo(countAndCostlabel.snp.bottom).offset(12)
                make.left.right.equalTo(view.safeAreaLayoutGuide)
                make.bottom.equalTo(getOrder.snp.top).offset(-12)
            }
            
            getOrder.snp.makeConstraints { make in
                make.left.right.equalTo(view.safeAreaLayoutGuide).inset(16)
                make.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
                make.height.equalTo(56)
            }
            
            promoInputView.snp.makeConstraints { make in
                make.left.right.equalToSuperview()
                make.bottom.equalTo(view.keyboardLayoutGuide.snp.top)
                make.height.equalTo(76)
            }
        }
    }
    
    
// MARK: - UITableView Delegate & DataSource
    
    extension CartViewController: UITableViewDelegate, UITableViewDataSource {
        
        func numberOfSections(in tableView: UITableView) -> Int {
            
            return availableRecomendations.isEmpty ? 2 : 3
        }
        
        func tableView(
            _ tableView: UITableView,
            numberOfRowsInSection section: Int
        ) -> Int {
            
            if section == 0 {
                return cartManager.products.count
            }
            
            return 1
        }
        
        func tableView(
            _ tableView: UITableView,
            cellForRowAt indexPath: IndexPath
        ) -> UITableViewCell {
            
            // Итоговая сумма и промокод.
            if indexPath.section == summarySection {
                
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: CartSummaryCell.reuseId,
                    for: indexPath
                ) as! CartSummaryCell
                
                cell.update(
                    count: cartManager.totalCount,
                    price: cartManager.totalPrice
                )
                
                cell.onPromoTap = { [weak self] in
                    self?.showPromoInput()
                }
                
                return cell
            }
            
            switch indexPath.section {
                
                // Товары корзины.
            case 0:
                
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: CartProductCell.reuseId,
                    for: indexPath
                ) as! CartProductCell
                
                let item = cartManager.products[indexPath.row]
                
                cell.update(item)
                
                cell.onDeleteTap = { [weak self] item in
                    
                    self?.cartManager.deleteProduct(item)
                    
                    self?.tableView.reloadData()
                    self?.update()
                }
                
                cell.onQuantityChanged = { [weak self] quantity in
                    
                    self?.cartManager.updateQuantity(
                        at: indexPath.row,
                        quantity: quantity
                    )
                    
                    if self?.cartManager.totalCount == 0 {
                        
                        self?.dismiss(animated: true)
                        return
                    }
                    
                    self?.tableView.reloadData()
                    self?.update()
                }
                
                return cell
                
                // Рекомендации.
            case 1:
                
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: CartRecomendationCell.reuseId,
                    for: indexPath
                ) as! CartRecomendationCell
                
                cell.update(availableRecomendations)
                
                cell.onProductSelected = { [weak self] product in
                    
                    guard let self = self else { return }
                    
                    let selectedOption =
                    product.options?.first?.values.first ?? ""
                    
                    let item = CartItem(
                        product: product,
                        size: selectedOption,
                        dough: "",
                        quantity: 1
                    )
                    
                    cartManager.addProduct(item)
                    
                    // Обновляем корзину и рекомендации.
                    self.tableView.reloadData()
                    self.update()
                }
                
                return cell
                
            default:
                
                return UITableViewCell()
            }
        }
        
        func tableView(
            _ tableView: UITableView,
            heightForRowAt indexPath: IndexPath
        ) -> CGFloat {
            
            if indexPath.section == summarySection {
                return UITableView.automaticDimension
            }
            
            switch indexPath.section {
                
            case 0:
                return 170
                
            case 1:
                return 260
                
            default:
                return 0
            }
        }
    }
