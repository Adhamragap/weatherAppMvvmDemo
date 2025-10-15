//
//  WeatheViewModel.swift
//  WeatherHelper
//
//  Created by adham ragap on 13/10/2025.
//

import Foundation
import CoreLocation

class WeatherViewModel:ObservableObject{
   
    
    @Published var weatherObject: WeatherResponse?
   
    private  var locationManager =  LocationManager()
    init() {
        locationManager.sendLocationClosure = { loc in
            self.fetchWeather(lat: loc.coordinate.latitude, lon: loc.coordinate.longitude)
        }
           // locationManager.delegate = self
        }
    func fetchWeather(lat:Double,lon:Double) {
        weatherService().getWeather(lat: lat, lon: lon) {  (weather:WeatherResponse?,error) in
            if error == nil {
                guard let weather = weather else {
                    return
                }
                self.weatherObject = weather
            }else {
                print(error!.localizedDescription)
            }
        }
        }
//    func didUpdateLocation(_ location: CLLocation) {
//        fetchWeather(lat: location.coordinate.latitude, lon: location.coordinate.longitude)
//    }
}

