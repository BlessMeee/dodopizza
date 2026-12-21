import Foundation

protocol CategoryServiceProtocol {
    func fetchCategories (
        completion: @escaping (Result<[Category], Error> ) -> Void)
}

final class CategoryService: CategoryServiceProtocol {
    
    // MARK: - Properties
    private let url = URL(string: "http://localhost:3001/categories")!
}
    // MARK: - Public Methods
extension CategoryService {
    func fetchCategories(completion: @escaping (Result<[Category], Error>) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            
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
                let categories = try JSONDecoder().decode([Category].self, from: data)
                
                DispatchQueue.main.async {
                    completion(.success(categories))
                }
            }
            catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
    
}
