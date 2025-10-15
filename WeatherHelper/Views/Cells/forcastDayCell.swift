//
//  forcastDayCell.swift
//  WeatherHelper
//
//  Created by adham ragap on 13/10/2025.
//

import SwiftUI

struct forcastDayCell: View {
    let index:Int
    let dayWeather:Day
    var title:String {
        if index == 0 {
            return "Today"
        }else {
         return getDayName(after: index)
        }
    }
    var body: some View {
        HStack(spacing: 10) {
            Text(title)
                .font(.headline)
                .frame(width: 100, alignment: .leading)

            AsyncImage(url: URL(string: "https:\(dayWeather.condition.icon)")) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 35, height: 35)
            } placeholder: {
                ProgressView()
            }

            Spacer()
            HStack(spacing: 4) {
                  Text("\(Int(dayWeather.maxtemp_c))°")
                      .font(.body)
                      .fontWeight(.semibold)
                  Text("-")
                      .font(.body)
                      
                  Text("\(Int(dayWeather.mintemp_c))°")
                      .font(.body)
                      
              }
              .frame(width: 80, alignment: .trailing)
          }
          .padding(.horizontal)
         .padding(.vertical, 8)
          .background(Color.white.opacity(0.1))
          
    }
    func getDayName(after days: Int) -> String {
        let date = Calendar.current.date(byAdding: .day, value: days, to: Date())!
        
        let formatter = DateFormatter()
        formatter.dateFormat = "E"
        return formatter.string(from: date)
    }
}

struct forcastDayCell_Previews: PreviewProvider {
    static var previews: some View {
        forcastDayCell(index:0,dayWeather:Day(maxtemp_c: 5, mintemp_c: 5, condition: Condition(text: "sunny", icon: "aa")) )
    }
}
