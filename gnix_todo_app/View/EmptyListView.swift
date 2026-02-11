//
//  EmptyListView.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI

struct EmptyListView: View {
  
  @State private var isAnimating = false
  
  let images: [String] = [
    "illustration-no1",
    "illustration-no2",
    "illustration-no3"
  ]
  
  let tips: [String] = [
    "Use your time wisely.",
    "Slow and steady wins the race.",
    "Keep it short and sweet.",
    "Put hard tasks first.",
    "Reward yourself after work.",
    "Collect tasks ahead of time.",
    "Each night schedule for tomorrow."
  ]
  
  @ObservedObject var theme = ThemeSettings.shared
  var themes :[ThemeModel] = themeData
  
  var body: some View {
    ZStack{
      VStack(alignment: .center, spacing: 20){
        Image("\(images.randomElement() ?? self.images[0])")
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .frame(minWidth: 256,idealWidth: 280,maxWidth: 360,
                 minHeight: 256,idealHeight: 280,maxHeight: 360,alignment: .center)
          .layoutPriority(1)
          .foregroundColor(themes[self.theme.themeSettings].themeColor)
      }
      .padding(.horizontal)
    }
    .frame(minWidth: 0,maxWidth: .infinity,minHeight: 0,maxHeight: .infinity)
    .background(Color("ColorBase"))
    .edgesIgnoringSafeArea(.all)
  }
}

#Preview {
  EmptyListView()
}
