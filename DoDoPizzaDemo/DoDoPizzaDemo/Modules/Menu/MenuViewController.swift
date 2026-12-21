
import UIKit
import SnapKit


/*
 Responsibilities:
 
 Clean Architecture
 scalability (SRP - 1 object = 1 responsibility)
 maintability (LoB - 1 responsibility = 1 container)
 testability (DIP - dependency inversion, POP)
 
 */

/*
 All dependecies (services) container
 Global interface to services
 */

//MARK: - Configurator
final class MenuConfigurator {
    
    static func configure() -> MenuViewController {
        
        let productService = di.productService
        let categoryService = di.categoryService
        let promoService = di.promoService
        let storyService = di.storyService
        let cartManager = di.cartManager
        
        let viewController = MenuViewController.init(
            productService: productService,
            categoryService: categoryService,
            promoService: promoService,
            storyService: storyService,
            cartManager: cartManager)
        
        return viewController
    }
}

final class MenuViewController: UIViewController {
//MARK: - Dependencies
    
    private let productService: ProductServiceProtocol
    private let categoryService: CategoryServiceProtocol
    private let promoService: PromoServiceProtocol
    private let storyService: StoryServiceProtocol
    private let cartManager: CartManagerProtocol
  
 //MARK: - Properties
    
    private var products: [Product] = []
    private var categories: [Category] = []
    private var promos: [Promo] = []
    private var stories: [Story] = []
    
//MARK: - Initialization
    
    init(productService: ProductServiceProtocol,
         categoryService: CategoryServiceProtocol,
         promoService: PromoServiceProtocol,
         storyService: StoryServiceProtocol,
         cartManager: CartManagerProtocol) {
        self.productService = productService
        self.categoryService = categoryService
        self.promoService = promoService
        self.storyService = storyService
        self.cartManager = cartManager
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
//MARK: - UI Components
//1
    private lazy var adressButton: UIButton = {
        var configuration = UIButton.Configuration.plain()
        configuration.title = "Укажите адрес"
        configuration.baseForegroundColor = .black
        configuration.contentInsets = NSDirectionalEdgeInsets(
            top: 0, leading: 56, bottom: 0, trailing: 8
        )
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { _ in
            self.addressButtonTap()
            //self.navigateToAddressFormScreen()
        })
        button.accessibilityIdentifier = "addressButton"
        
        let iconView = UIImageView(
            image: UIImage(systemName: "fork.knife")
        )

        iconView.tintColor = .systemOrange
        iconView.contentMode = .center
        iconView.backgroundColor = .systemGray6
        iconView.layer.cornerRadius = 22
        iconView.clipsToBounds = true
        iconView.isUserInteractionEnabled = false

        button.addSubview(iconView)

        iconView.snp.makeConstraints { make in
            make.leading.centerY.equalToSuperview()
            make.width.height.equalTo(44)
        }

        return button
    }()
    
//2
    private lazy var cartButton: UIButton = {
       
        var configuration = UIButton.Configuration.filled()
        configuration.cornerStyle = .capsule
        configuration.baseBackgroundColor = .systemOrange
        //configuration.baseForegroundColor = UIColor.black
        configuration.buttonSize = .large
        let image = UIImage(named: "basket")?.withRenderingMode(.alwaysTemplate)
       
        let size = CGSize(width: 20, height: 20)
        let renderer = UIGraphicsImageRenderer(size: size)

        configuration.image = renderer.image { _ in
            image?.draw(in: CGRect(origin: .zero, size: size))
        }.withRenderingMode(.alwaysTemplate)
        
        configuration.baseForegroundColor = .white
        configuration.imagePlacement = .leading
        configuration.imagePadding = 8
        configuration.titleAlignment = .trailing
        configuration.title = "0 р"
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { _ in
            self.cartButtonTap()
            //self.navigateToBasketScreen()
        })
        button.accessibilityIdentifier = "cartButton"
        
        return button
    }()
    
//3
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        
        tableView.accessibilityIdentifier = "menuTableView"

        tableView.backgroundColor = .white
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false

        tableView.delegate = self
        tableView.dataSource = self

        tableView.register(
            PromoCell.self,
            forCellReuseIdentifier: PromoCell.reuseId
        )

        tableView.register(
            CategoryCell.self,
            forCellReuseIdentifier: CategoryCell.reuseId
        )

        tableView.register(
            ProductCell.self,
            forCellReuseIdentifier: ProductCell.reuseId
        )
        
        tableView.register(StoryCell.self, forCellReuseIdentifier: StoryCell.reuseId)

        return tableView
    }()

//MARK: - lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
        fetchData()
        updateCartButton()
        setupNotifications()
    }
}

//MARK: - Event Handler

extension MenuViewController {
    private func addressButtonTap() {
        self.navigateToAddressFormScreen()
    }
    
    private func cartButtonTap() {
        self.navigateToBasketScreen()
    }
    
    private func storyCellSelect(story: Story) {
        self.navigateToStoryScreen(story)
    }
    
    private func promoCellSelect(promo: Promo) {
        self.navigateToDetailProductScreen(promo)
    }
   
    private func catgoryCellSelect(category: Category) {
        self.navigateToCategoryRow(category)
    }
    
    private func productCellSelect(product: Product) {
        navigateToDetailProductScreen(product)
    }
}

//MARK: - Update UI

extension MenuViewController {

    private func updateCartButton() {
        let price = cartManager.totalPrice

        cartButton.configuration?.title = "\(price) ₽"
        
        if price == 0 {
            cartButton.isHidden = true
        } else {
            cartButton.isHidden = false
        }
    }
}

//MARK: - Business Logic

extension MenuViewController {
    
    private func fetchData() {
 
        productService.fetchProducts { result in
            
            switch result {
            case .success(let products):
                self.products = products
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Ошибка загрузки товаров: \(error)")
            }
        }
        
        categoryService.fetchCategories { result in
            switch result {
            case .success(let categories):
                self.categories = categories
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Ошибка загрузки категорий: \(error)")
            }
        }
        
        promoService.fetchPromos { result in
            switch result {
            case .success(let promos):
                self.promos = promos
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Ошибка загрузки промо: \(error)")
            }
            
        }

        storyService.fetchStories { result in
            switch result {
                
            case .success(let stories):
                self.stories = stories
                self.tableView.reloadData()
                
            case .failure(let error):
                print("Ошибка загрузки историй: \(error)")
            }
        }

        tableView.reloadData()
    }
}

//MARK: - Observers

extension MenuViewController {
    private func setupNotifications() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(cartDidUpdate),
            name: .cartUpdated,
            object: nil
        )
    }
    
    @objc private func cartDidUpdate() {
        updateCartButton()
    }
}


//MARK: - Navigation

extension MenuViewController {
    
    private func navigateToDetailProductScreen(_ promo: Promo) {
        guard let product = products.first(where: {$0.image == promo.image}) else {
            return
        }
        let detailVC = DetailProductConfigurator.configure()
        detailVC.update(product)
        self.present(detailVC, animated: true)
    }
    
    private func navigateToStoryScreen(_ story: Story) {
        let storyVC = StoryViewController()
        self.present(storyVC, animated: true)
    }
    
    private func navigateToDetailProductScreen (_ product: Product) {
        let detailVC = DetailProductConfigurator.configure()
        detailVC.update(product)
        detailVC.onProductAdded = { [weak self] in
            self?.updateCartButton()
        }
        present(detailVC, animated: true)
    }
    
    private func navigateToCategoryRow (_ category: Category) {
        let indexToScroll = category.indexToScroll
        let indexPath = IndexPath(row: indexToScroll, section: 3)
        tableView.scrollToRow(at: indexPath, at: .top, animated: true)
    }
    
    private func navigateToBasketScreen() {
        let basketVC = CartConfigurator.configure()
        self.present(basketVC, animated: true)
    }
    
    private func navigateToAddressFormScreen() {
        let addressFormVC = AddressFormViewConfigurator.configure()
        
        addressFormVC.modalPresentationStyle = .fullScreen
        addressFormVC.modalTransitionStyle = .coverVertical
        
        self.present(addressFormVC, animated: true)
    }
}


//MARK: - Layout

extension MenuViewController {
    
    
    private func setupViews() {
        view.backgroundColor = .white
        view.addSubview(tableView)
        view.addSubview(adressButton)
        view.addSubview(cartButton)
    }

    private func setupConstraints() {
        adressButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.leading.equalTo(view.safeAreaLayoutGuide).offset(16)
            make.height.equalTo(44)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        cartButton.snp.makeConstraints { make in
            make.right.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
}

//MARK: - TableView Delegate & DataSource

extension MenuViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let product = products[indexPath.row]
        self.productCellSelect(product: product)
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        
        switch section {
        case 0:
            return 1
        case 1:
            return 1
        case 2:
            return 1
        case 3:
            return products.count
        default:
            return 0
        }
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: StoryCell.reuseId, for: indexPath) as! StoryCell
            
            
            cell.onStorySelected = { story in
                //self.navigateToStoryScreen(story)
                self.storyCellSelect(story: story)
            }
            cell.update(stories)
            return cell
            
        case 1:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PromoCell.reuseId,
                for: indexPath
            ) as! PromoCell
            
            cell.onPromoSelected = { promo in
                //print("promo in vc ->", promo)
                
                self.promoCellSelect(promo: promo)
                //self.navigateToDetailProductScreen(promo)
                
            }
            
            cell.update(promos)
            return cell
            
        case 2:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: CategoryCell.reuseId,
                for: indexPath
            ) as! CategoryCell
            
            cell.onCategorySelected = { category in
                self.catgoryCellSelect(category: category)
                //self.navigateToCategoryRow(category)
            }
            
            cell.update(categories)
            return cell
            
        case 3:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: ProductCell.reuseId,
                for: indexPath
            ) as! ProductCell
            
            cell.accessibilityIdentifier = "productCell_\(indexPath.row)"
            
            cell.update(products[indexPath.row])
            return cell
            
        default:
            return UITableViewCell()
        }
    }
}



