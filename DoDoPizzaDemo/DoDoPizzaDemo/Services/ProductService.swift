

import Foundation

protocol ProductServiceProtocol {
    func fetchProducts(completion: @escaping (Result<[Product], Error>) -> Void)
    func fetchRecommendations(completion: @escaping (Result<[Product], Error>) -> Void)
}

final class ProductService: ProductServiceProtocol {

    private let url = URL(string: "http://localhost:3001/products")!
    private let urlRecommendations = URL(string: "http://localhost:3001/recomendations")!

    func fetchProducts(completion: @escaping (Result<[Product], Error>) -> Void) {
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            print(Thread.current)
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(URLError(.badServerResponse)))
                }
                return
            }

            do {
                let products = try JSONDecoder().decode([Product].self, from: data)

                DispatchQueue.main.async {
                    completion(.success(products))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }

        }.resume()
    }
    
    
    func fetchRecommendations(completion: @escaping (Result <[Product], Error>) -> Void) {
        
        URLSession.shared.dataTask(with: urlRecommendations) { data, response, error in
            
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(URLError(.badServerResponse)))
                }
                return
            }
            
            do {
                let recommendations = try JSONDecoder().decode([Product].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(recommendations))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}



/*
final class ProductService {

    private let products: [Product] = [
        Product(
            name: "3 Пиццы",
            detail: "Любые 3 пиццы на выбор",
            price: 990,
            image: "3pizzas",
            options: [
                ProductOption(
                    title: "Пиццы",
                    values: ["Маргарита", "4 Сыра", "Пепперони", "Песто"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "ДоДо Бокс",
            detail: "Крылья, картошка фри, напиток",
            price: 590,
            image: "doDoBox",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["S", "M", "XL", "XXL"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Чикен Бокс",
            detail: "Нагетсы, крылья куриные, напиток",
            price: 550,
            image: "chickenBox",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["S", "M", "XL", "XXL"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Пицца + напиток",
            detail: "Любая пицца, любой напиток",
            price: 690,
            image: "pizzaAndDrink",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["S", "M", "XL", "XXL"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Гавайская",
            detail: "Цыплёнок, ананасы, моцарелла, томатный соус",
            price: 590,
            image: "hawaii",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
            ),
        Product(
            name: "Маргарита",
            detail: "Моцарелла, томаты, томатный соус",
            price: 490,
            image: "margarita",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
        ),
        Product(
            name: "Пепперони",
            detail: "Пепперони, моцарелла, томатный соус",
            price: 650,
            image: "pepperoni",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
        ),
        Product(
            name: "Дьябола",
            detail: "Острые колбаски, халапеньо, соус барбекю",
            price: 499,
            image: "diabolo",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
        ),
        Product(
            name: "Масала",
            detail: "Цыпленок, сладкий перец, соус масала",
            price: 550,
            image: "masala",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
        ),
        Product(
            name: "Сырная",
            detail: "пармезан, моцарелла, сыры чеддер",
            price: 520,
            image: "cheese",
            options: [
                ProductOption(
                    title: "Размер",
                    values: ["20 см", "25 см", "30 см", "35 см"]
                ),
                ProductOption(
                        title: "Тесто",
                        values: ["Традиционное", "Тонкое"]
                    )
            ],
            toppings: [
                ExtraComponent(image: "spicyBeef", name: "Пряная говядина", cost: 59),
                ExtraComponent(image: "pickles", name: "Маринованные огурчики", cost: 59),
                ExtraComponent(image: "macarella", name: "Мацарелла", cost: 59),
                ExtraComponent(image: "tomatoes", name: "Помидоры", cost: 59),
                ExtraComponent(image: "cheeseCrust", name: "Сырный бортик", cost: 59),
                ExtraComponent(image: "mashrooms", name: "Грибы", cost: 59)
            ]
        ),
        Product(
            name: "Креветки",
            detail: "Креветки, панировка",
            price: 365,
            image: "shrimps",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["6", "9", "12", "16"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Брусничные ДоДо Чизы",
            detail: "Сыр, брусничный соус",
            price: 290,
            image: "brusnichnieDoDoChisi",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["6", "9", "12", "16"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Наггетсы",
            detail: "Курица",
            price: 199,
            image: "chickenNuggets",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["6", "9", "12", "16"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Куриные крылья",
            detail: "Куриные крылья",
            price: 310,
            image: "chickenWingsBBQ",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["6", "9", "12", "16"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Добрый кола",
            detail: "       ",
            price: 99,
            image: "cola",
            options: [
                ProductOption(
                    title: "Объем",
                    values: ["0,2 л", "0,3 л", "0,5 л"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Клубничный мохито",
            detail: "        ",
            price: 129,
            image: "strawberryMoxito",
            options: [
                ProductOption(
                    title: "Объем",
                    values: ["0,2 л", "0,3 л", "0,5 л"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Апельсиновый сок",
            detail: "         ",
            price: 99,
            image: "orangeJuice",
            options: [
                ProductOption(
                    title: "Объем",
                    values: ["0,2 л", "0,3 л", "0,5 л"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Вода",
            detail: "         ",
            price: 89,
            image: "water",
            options: [
                ProductOption(
                    title: "Объем",
                    values: ["0,2 л", "0,3 л", "0,5 л"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Торт Рикотта с грушей",
            detail: "Нежная сырная начинка, сочные кусочки груши и хруст миндальных лепестков.",
            price: 209,
            image: "cakeRikota",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["1 шт"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "ДодоБоны",
            detail: " Когда сливочное встречается с пряным, получаются горячие булочки с корицей в фирменном пломбирном соусе",
            price: 209,
            image: "doDoBoni",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["3 шт", "6 шт", "9 шт"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Сырники",
            detail: "Любимый десерт многих гостей — румяные сырники из печи. Нежные, в меру сладкие и напоминающие детство",
            price: 209,
            image: "sirniki",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["3 шт", "6 шт", "9 шт"]
                )
            ],
            toppings: []
        ),
        Product(
            name: "Шарлотка",
            detail: "Горячий пирог из печи с рассыпчатой крошкой и кислинкой зеленого яблока",
            price: 209,
            image: "sharlotka",
            options: [
                ProductOption(
                    title: "Количество",
                    values: ["1 шт"]
                )
            ],
            toppings: []
        )
    ]

    func fetchProducts() -> [Product] {
        return products
    }
}
*/
