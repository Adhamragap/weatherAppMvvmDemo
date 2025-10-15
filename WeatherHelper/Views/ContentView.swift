//
//  ContentView.swift
//  WeatherHelper
//
//  Created by adham ragap on 13/10/2025.
//

import SwiftUI
import CoreLocation

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    var backgroundImageName: String {
        let hour = Calendar.current.component(.hour, from: Date())
        
        if hour >= 5 && hour < 18 {
            return "day"
        } else {
            return "evening"
        }
    }
    var body: some View {
        NavigationView{
            ZStack {
                // Background Image
                Image(backgroundImageName)
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(0.69)
                VStack(spacing: 20) {
                    VStack(spacing: 5) {
                        Text(viewModel.weatherObject?.location.name ?? "UN defined location")
                            .font(.largeTitle)
                            .foregroundColor(Color("MainColor"))
                            .bold()
                        Text("\(Int(viewModel.weatherObject?.current.temp_c ?? 0))°")
                        
                            .font(.largeTitle)
                            .foregroundColor(Color("MainColor"))
                            .bold()
                        Text(viewModel.weatherObject?.current.condition.text ?? "Not found")
                        
                            .font(.largeTitle)
                            .foregroundColor(Color("MainColor"))
                        
                        HStack{
                            Text("H:\(Int(viewModel.weatherObject?.forecast.forecastday[0].day.maxtemp_c ?? 0))")
                                .font(.largeTitle)
                                .foregroundColor(Color("MainColor"))
                            Text("L:\(Int(viewModel.weatherObject?.forecast.forecastday[0].day.mintemp_c ?? 0))")
                                .font(.largeTitle)
                                .foregroundColor(Color("MainColor"))
                        }
                        if let iconURL = viewModel.weatherObject?.current.condition.icon {
                            AsyncImage(url: URL(string: "https:\(iconURL)")) { image in
                                image.resizable()
                                    .frame(width: 50, height: 50)
                            } placeholder: {
                                ProgressView()
                            }
                        }
                        
                        
                    }
                    .padding(.top, 60)
                    Spacer()
                    VStack(spacing: 10) {
                        Text("3-DAY FORECAST")
                            .font(.caption)             .foregroundColor(Color("MainColor"))
                        if let forcastDay = viewModel.weatherObject?.forecast.forecastday {
                            
                            List(forcastDay.indices, id: \.self){ index in
                                let day = forcastDay[index]
                                NavigationLink(destination: dayHoursView(hours: day.hour)) {
                                    
                                    
                                    forcastDayCell(
                                        index: index, dayWeather: day.day
                                    ).listRowBackground(Color.clear)
                                        .background(Color.clear)
                                    
                                }
                                .listRowBackground(Color.clear)
                                   
                                
                            }
                            .onAppear {
                                                UITableView.appearance().backgroundColor = .clear
                                                UITableViewCell.appearance().backgroundColor = .clear
                                            }
                            .background(Color.clear)
                            .frame(maxWidth: 350)
                            .frame(maxWidth: .infinity, alignment: .center)
                            
                        }
                        
                        
                        Spacer()
                        
                        HStack(spacing: 50) {
                            VStack {
                                Text("VISIBILITY")
                                    .font(.body)
                                    .foregroundColor(Color("MainColor"))
                                Text("\(Int(viewModel.weatherObject?.current.vis_km ?? 0)) km")
                                    .font(.title3)
                                
                            }
                            VStack {
                                Text("HUMIDITY")
                                    .font(.body)
                                    .foregroundColor(Color("MainColor"))
                                Text("\(Int(viewModel.weatherObject?.current.humidity ?? 0)) %")
                                    .font(.title3)
                                
                            }
                        }
                        
                        HStack(spacing: 50) {
                            VStack {
                                Text("FEELS LIKE")
                                    .font(.body)
                                    .foregroundColor(Color("MainColor"))
                                Text("\(Int(viewModel.weatherObject?.current.feelslike_c ?? 0))°")
                                    .font(.title3)
                                
                            }
                            VStack {
                                Text("PRESSURE")
                                    .font(.body)
                                    .foregroundColor(Color("MainColor"))
                                Text(" \(Int(viewModel.weatherObject?.current.pressure_mb ?? 0)) mb")
                                    .font(.title3)
                                
                            }
                        }
                        Spacer()
                    }.padding()
                }
            }
            
        }
    }

        
        
        
        
    
    
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }
}
