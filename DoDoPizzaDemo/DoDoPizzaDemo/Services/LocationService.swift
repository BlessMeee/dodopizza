import CoreLocation

protocol LocationServiceProtocol {
    func fetchCurrentLocation(completion: @escaping (CLLocation) -> Void)
}

final class LocationService: NSObject, LocationServiceProtocol {

    // MARK: - Properties
    private let locationManager = CLLocationManager()
    
    // MARK: - Callbacks
    private var onLocationFetched: ((CLLocation) -> Void)?
    
    // MARK: - Initialization
    override init() {
        super .init()
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
    
}
    // MARK: - Public Methods
extension LocationService {
    func fetchCurrentLocation(completion: @escaping (CLLocation) -> Void) {
        locationManager.startUpdatingLocation()
        onLocationFetched = completion
    }
}

// MARK: - CLLocationManagerDelegate

extension LocationService: CLLocationManagerDelegate {
    //1
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        
        switch status {
        case .authorizedWhenInUse, .authorizedAlways:
            print("Геолокация разрешена")
        
        case .denied, .restricted:
            print("Доступ к геолокации запрещен")
            
        case .notDetermined:
            print("Пользователь еще не выбрал разрешение")
            
        @unknown default:
            break
        }
    }
    //2
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        guard let location = locations.last else { return }
        print("Latitude: \(location.coordinate.latitude), Longitude: \(location.coordinate.longitude)")
        
        locationManager.stopUpdatingLocation()
        
        onLocationFetched?(location)
    }
    
    
    
}

