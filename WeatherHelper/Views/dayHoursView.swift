//
//  dayHoursView.swift
//  WeatherHelper
//
//  Created by adham ragap on 14/10/2025.
//

import SwiftUI

struct dayHoursView: View {
    var hours:[Hour]
   
    var backgroundcolor: UIColor {
            let hour = Calendar.current.component(.hour, from: Date())
            
            if hour >= 5 && hour < 18 {
                return UIColor(red: 0.89, green: 0.63, blue: 0.44, alpha: 1.00)
                

            } else {
                return
                UIColor(red: 0.24, green: 0.27, blue: 0.48, alpha: 1.00)
            }
        }
    var body: some View {
       
        ZStack {
          backgroud
           listView
           
            
        }
        
    }
    
    var backgroud :some View {
        Color(backgroundcolor)
            .ignoresSafeArea()
           
    }
    var listView: some View {
        List(hours, id: \.time) { hour in
           
        HStack(spacing: 16)  {
            Text(formatHour(hour.time))
                                   .font(.headline)
                                   .frame(width: 60, alignment: .leading)
                                   .foregroundColor(.white)
            AsyncImage(url: URL(string: "https:\(hour.condition.icon)")) { image in
                                  image
                                      .resizable()
                                      .scaledToFit()
                                      .frame(width: 30, height: 30)
                              } placeholder: {
                                  ProgressView()
                              }

                              Spacer()
            Text("\(Int(hour.temp_c))°")
                                   .font(.title3)
                                   .bold()
                                   .foregroundColor(.white)
        }
        
                           .padding(.vertical, 6)
                           .listRowBackground(Color.black.opacity(0.25))
                           .background(Color.clear)
        }  .listStyle(PlainListStyle())
            .padding(.horizontal)
            
            .onAppear {
                UITableView.appearance().backgroundColor = .clear
                UITableViewCell.appearance().backgroundColor = .clear
            }
    }
    func formatHour(_ timeString: String) -> String {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd HH:mm"
            if let date = formatter.date(from: timeString) {
                formatter.dateFormat = "HH:mm"
                return formatter.string(from: date)
            }
            return timeString
        }
}

struct dayHoursView_Previews: PreviewProvider {
    static var previews: some View {
        dayHoursView(hours:[ Hour(time: "2", temp_c: 10, condition: Condition(text: "ss", icon: "nn"))])
    }
}
