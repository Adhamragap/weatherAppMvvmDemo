//
//  LocationManager.swift
//  WeatherHelper
//
//  Created by adham ragap on 13/10/2025.
//

import Foundation
import CoreLocation
protocol LocationManagerDelegate: AnyObject {
    func didUpdateLocation(_ location: CLLocation)
}
class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    weak var delegate: LocationManagerDelegate?
    var sendLocationClosure:((CLLocation)->Void)?
    override init() {
        super.init()
        manager.delegate = self
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        DispatchQueue.main.async {
            self.sendLocationClosure?(location)
            //self.location = location
            self.delegate?.didUpdateLocation(location)
        }
    }
}
