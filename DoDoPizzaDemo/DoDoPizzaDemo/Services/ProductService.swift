

import Foundation

protocol ProductServiceProtocol {
    func fetchProducts(completion: @escaping (Result<[Product], Error>) -> Void)
    func fetchRecommendations(completion: @escaping (Result<[Product], Error>) -> Void)
}

final class ProductService: ProductServiceProtocol {
    
    // MARK: - Properties
    private let url = URL(string: "http://localhost:3001/products")!
    private let urlRecommendations = URL(string: "http://localhost:3001/recomendations")!
    private let session: URLSession
    
    //MARK: - Initialization
    init(session: URLSession = .shared) {
        self.session = session
    }
}
    
    // MARK: - Public Methods
    extension ProductService {
        
        func fetchProducts(completion: @escaping (Result<[Product], Error>) -> Void) {
            
            session.dataTask(with: url) { data, response, error in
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
            
            session.dataTask(with: urlRecommendations) { data, response, error in
                
                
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
