import CoreLocation

final class LocationService: NSObject {
    
    private let locationManager = CLLocationManager()
    private var onLocationFetched: ((CLLocation) -> Void)?
    
    
    
    override init() {
        super .init()
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
    
    func fetchCurrentLocation(completion: @escaping (CLLocation) -> Void) {
        locationManager.startUpdatingLocation()
        onLocationFetched = completion
    }
}






extension LocationService: CLLocationManagerDelegate {
    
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
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        guard let location = locations.last else { return }
        print("Latitude: \(location.coordinate.latitude), Longitude: \(location.coordinate.longitude)")
        
        locationManager.stopUpdatingLocation()
        
        onLocationFetched?(location)
    }
    
    
    
}
