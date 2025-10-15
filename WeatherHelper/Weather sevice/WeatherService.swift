//
//  WeatherService.swift
//  WeatherHelper
//
//  Created by adham ragap on 14/10/2025.
//

import Foundation
class weatherService {
    func getWeather<T:Codable>(lat:Double,lon:Double, completion: @escaping (T?,Error?) -> Void){
    guard let url = URL(string: "https://api.weatherapi.com/v1/forecast.json?key=df76527004bf4f07aa4235359251210&q=\(lat),\(lon)&days=3") else {
           print("❌ Invalid URL")
           return
       }
    URLSession.shared.dataTask(with: url) { data, response, error in
           if let error = error {
               print("Error loading data:", error.localizedDescription)
               completion(nil,error)
               return
           }

           guard let data = data else {
               print("No data received")
               completion(nil,error)
               return
           }

           do {
               let decodedResponse = try JSONDecoder().decode(T.self, from: data)
               DispatchQueue.main.async {
                   completion(decodedResponse,nil)
               }
                 
           } catch {
               print("Error decoding JSON:", error)
               completion(nil,error)
           }
       }.resume()
}
}
