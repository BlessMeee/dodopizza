import Foundation
import CoreLocation

protocol GeocodeServiceProtocol {
    func fetchLocationFromAddress(_ addressText: String, completion: @escaping (CLLocation) -> Void)
    
    func fetchAddressFromLocation(_ location: CLLocation, completion: @escaping (GeocodedAddress) -> Void)
}

final class GeocodeService: GeocodeServiceProtocol {
    
    // MARK: - Properties
    let geoCoder = CLGeocoder()
}

    // MARK: - Public Methods
    extension GeocodeService {
    
//1
    func fetchLocationFromAddress(_ addressText: String, completion: @escaping (CLLocation) -> Void) {
        
        geoCoder.geocodeAddressString(addressText) { (placemarks, error) in
            if let error = error {
                print("Geocoding error: \(error.localizedDescription)")
                return
            }
            
            guard let placemark = placemarks?.first else {
                print("No placemarks found")
                return
            }
            
            let location = placemark.location
            print("Latitude: \(location?.coordinate.latitude ?? 0), Longtitude: \(location?.coordinate.longitude ?? 0)")
            
            if let location = location {
                completion(location)
            }
        
        
        
        
        }
    }
    
    
//2
    func fetchAddressFromLocation(_ location: CLLocation, completion: @escaping (GeocodedAddress) -> Void) {
        geoCoder.reverseGeocodeLocation(location, preferredLocale: Locale(identifier: "ru_RU")) {
            placemarks, error in
            
            if let error = error {
                print(error.localizedDescription)
                return
            }
            
            guard let place = placemarks?.first else {
                return
            }
            
            let address = GeocodedAddress(city: place.locality, street: place.thoroughfare, house: place.subThoroughfare)
            
            completion(address)
        }
    }
}
