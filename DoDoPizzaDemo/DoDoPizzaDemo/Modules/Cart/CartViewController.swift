import UIKit
import SnapKit

class CartViewController: UIViewController {

    private var products: [Product] = []
    private var productService = ProductService()
    private var recomendations: [Product] = []

    // Показываем только те рекомендации,
    // которых ещё нет в корзине.
    private var availableRecomendations: [Product] {
        recomendations.filter { product in
            !CartManager.shared.products.contains { item in
                item.product.image == product.image
            }
        }
    }

    private var summarySection: Int {
        return availableRecomendations.isEmpty ? 1 : 2
    }

    private let promoInputView = PromoInputView()

    var countAndCostlabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        return label
    }()

    private lazy var getOrder: UIButton = {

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

    override func viewDidLoad() {
        super.viewDidLoad()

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

    func setupViews() {

        view.backgroundColor = .white
        title = "Корзина"

        view.addSubview(tableView)
        view.addSubview(countAndCostlabel)
        view.addSubview(getOrder)
        view.addSubview(promoInputView)

        promoInputView.isHidden = true
    }

    func setupConstraints() {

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

    func update() {

        let count = CartManager.shared.totalCount
        let price = CartManager.shared.totalPrice

        countAndCostlabel.text = "\(count) товара на \(price) р"

        getOrder.configuration?.title =
            "Оформить заказ на \(price.formatted()) р"
    }

    func fetchData() {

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

    private func showPromoInput() {

        promoInputView.isHidden = false
        promoInputView.activate()
    }
}

// MARK: - UITableView

extension CartViewController: UITableViewDelegate, UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {

        return availableRecomendations.isEmpty ? 2 : 3
    }

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        if section == 0 {
            return CartManager.shared.products.count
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
                count: CartManager.shared.totalCount,
                price: CartManager.shared.totalPrice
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

            let item = CartManager.shared.products[indexPath.row]

            cell.update(item)

            cell.onDeleteTap = { [weak self] item in

                CartManager.shared.deleteProduct(item)

                self?.tableView.reloadData()
                self?.update()
            }

            cell.onQuantityChanged = { [weak self] quantity in

                CartManager.shared.updateQuantity(
                    at: indexPath.row,
                    quantity: quantity
                )

                if CartManager.shared.totalCount == 0 {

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

                CartManager.shared.addProduct(item)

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
