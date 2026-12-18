import UIKit
import SnapKit
import MapKit

import CoreLocation

final class AddressFormViewController: UIViewController {
    
    private let myAddressesService = MyAddressesService()
    
    private let locationService = LocationService()
    private var geocodeService = GeocodeService()
    private var currentAddress: GeocodedAddress?
    private var selectedAddressId: UUID?
    
    let addressPanelView = AddressPanelView()
    
    private let pinImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "mappin")
        imageView.tintColor = .systemOrange
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    
    private lazy var closeButton: UIButton = {
        
        var configuration = UIButton.Configuration.filled()
        configuration.image = UIImage(systemName: "xmark")
        configuration.baseForegroundColor = .black
        configuration.baseBackgroundColor = .systemGray6
        configuration.cornerStyle = .capsule
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { [weak self] _ in
            self?.dismiss(animated: true)})
        
        return button
    }()
    
    private lazy var deliverySegmentControl: UISegmentedControl = {
        var control = UISegmentedControl(items: ["Доставка", "В пиццерии"])
        
        control.selectedSegmentIndex = 0
        control.selectedSegmentTintColor = .systemOrange
        control.backgroundColor = .systemGray6
        
        control.setTitleTextAttributes([.foregroundColor: UIColor.black], for: .normal)
        
        control.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        
        control.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
        
        return control
    }()
    
    
    
    
    lazy var mapView: MKMapView = {
        var mapView = MKMapView()
        mapView.delegate = self
        
        return mapView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
        showCurrentLocationOnMap()
        observe()
        
    }
    
    func observe() {
        addressPanelView.onMyAddressTap = { [weak self] in
            self?.navigateToMyAddresses()
        }
        
        addressPanelView.onSaveButtonTap = { [ weak self] in
            self?.saveAddress()
        }
    }
    
    
    func setupViews() {
        view.backgroundColor = .white
        
        view.addSubview(mapView)
        view.addSubview(pinImageView)
        view.addSubview(addressPanelView)
        
        //        view.addSubview(tableView)
        view.addSubview(closeButton)
        view.addSubview(deliverySegmentControl)
    }
    
    func setupConstraints() {
        
        mapView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.bottom.equalTo(addressPanelView.snp.top)
            //make.height.equalToSuperview().multipliedBy(0.5)
        }
        
        pinImageView.snp.makeConstraints { make in
            make.centerX.equalTo(mapView)
            make.centerY.equalTo(mapView).offset(5)
            make.height.width.equalTo(40)
        }
        
        closeButton.snp.makeConstraints { make in
            make.top.left.equalTo(view.safeAreaLayoutGuide).offset(16)
            make.width.height.equalTo(44)
        }
        
        deliverySegmentControl.snp.makeConstraints { make in
            make.centerY.equalTo(closeButton)
            make.left.equalTo(closeButton.snp.right).offset(12)
            make.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        
        addressPanelView.snp.makeConstraints { make in
            make.left.right.equalTo(view)
            make.bottom.equalTo(view.keyboardLayoutGuide.snp.top)
        }
        
    }
    
    @objc private func segmentChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            print("Выбрана доставка")
        case 1:
            print("Выбрана пиццерия")
        default:
            break
        }
    }
}

//Отображение геопозиции:
extension AddressFormViewController {
    
    func fetchAddressFromLocation(_ location: CLLocation, completion: @escaping (GeocodedAddress) -> Void) {
        self.geocodeService.fetchAddressFromLocation(location) { address in
            completion(address)}
    }
    
    func showAddressOnMap(_ addressText: String) {
        
        geocodeService.fetchLocationFromAddress(addressText) { [weak self] location in
            guard let self else { return }
            self.showLocationOnMap(location)
        }
    }
    
    func showCurrentLocationOnMap() {
        locationService.fetchCurrentLocation { [weak  self] location in
            print(location)
            guard let self else { return }
            showLocationOnMap(location)
        }
    }
    
    private func showLocationOnMap(_ location: CLLocation) {
        print(location)
        let regionRadius: CLLocationDistance = 500.0
        
        let region = MKCoordinateRegion(center: location.coordinate, latitudinalMeters: regionRadius, longitudinalMeters: regionRadius)
        
        mapView.setRegion(region, animated: true)
    }
}

extension AddressFormViewController: MKMapViewDelegate {
    
    func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
        let center = mapView.centerCoordinate
        print("did change ->", center)
        
        let location = CLLocation(latitude: center.latitude, longitude: center.longitude)
        
        fetchAddressFromLocation(location) { [weak self] address in
            self?.currentAddress = address
            self?.addressPanelView.update(address.formattedAddress)
        }
    }
    
    func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
        let center = mapView.centerCoordinate
        print("will change ->", center)
    }
}


//Navigation
extension AddressFormViewController {
    
    func navigateToMyAddresses() {
        let myAddressesVC = MyAddressesViewController()
        
        myAddressesVC.onAddressSelected = { [weak self] address in
            self?.fillAddressForm(with: address )
        }
        
        self.present(myAddressesVC, animated: true)
    }
}

extension AddressFormViewController {
    
    private func saveAddress() {
        
        print("Город:", currentAddress?.city ?? "nil")
        print("Улица:", currentAddress?.street ?? "nil")
        print("Дом:", currentAddress?.house ?? "nil")
        
        guard let currentAddress = currentAddress,
              let city = currentAddress.city,
              let street = currentAddress.street else {
            print("Не удалось определить адрес")
            return
        }

        let house = currentAddress.house ?? ""

        let addressType = addressPanelView.addressTypeView.selectedType
        
        let details = addressPanelView.deliveryDetailView
        
        let entrance = details.entranceTextField.text
        let intercom = details.intercomTextField.text
        let floor = details.floorTextField.text
        let apartment = details.apartmentTextField.text
        let comment = details.deliveryInstructions.text
        
        let address = Address(id: UUID(), type: addressType, city: city, street: street, house: house, apartment: apartment, entrance: entrance, floor: floor, intercom: intercom, comment: comment)
        
        print(address)
        
        
        
        do {
            try myAddressesService.addAddresses(address)
            print("Адрес успешно сохранен")
        } catch {
            print("Ошибка сохранения:")
        }
    }
}

extension AddressFormViewController {
    
    private func fillAddressForm(with address: Address) {
        selectedAddressId = address.id
        let addressText = "\(address.city), \(address.street), \(address.house)"
        addressPanelView.update(addressText)
        
        let detailView = addressPanelView.deliveryDetailView
        addressPanelView.addressTypeView.selectType(address.type)
        
        detailView.apartmentTextField.text = address.apartment
        detailView.entranceTextField.text = address.entrance
        detailView.floorTextField.text = address.floor
        detailView.intercomTextField.text = address.intercom
        detailView.deliveryInstructions.text = address.comment
        
        showAddressOnMap(addressText)
    }
}
