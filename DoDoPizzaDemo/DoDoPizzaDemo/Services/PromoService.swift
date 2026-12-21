import Foundation

protocol PromoServiceProtocol {
    func fetchPromos (completion: @escaping (Result<[Promo], Error>) -> Void)
}


final class PromoService: PromoServiceProtocol {
    
    // MARK: - Properties
    private let url = URL(string: "http://localhost:3001/promos")!
}

extension PromoService {
    // MARK: - Public Methods
    
    func fetchPromos (completion: @escaping (Result<[Promo], Error>) -> Void) {
        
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
                let promos = try JSONDecoder().decode([Promo].self, from: data)
                
                DispatchQueue.main.async {
                    completion(.success(promos))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                
            }
        }.resume()
    }
}
