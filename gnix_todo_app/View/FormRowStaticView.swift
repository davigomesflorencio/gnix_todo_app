//
//  FormRowStaticView.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI

struct FormRowStaticView: View {
  
  var icon :String
  var firstText:String
  var secondText:String
  
  var body: some View {
    HStack{
      ZStack{
        RoundedRectangle(cornerRadius: 8,style: .continuous)
          .fill(Color.gray)
        Image(systemName: icon)
          .foregroundColor(.white)
      }
      .frame(width: 36,height: 36,alignment: .center)
      
      Text(firstText).foregroundColor(.gray)
      Spacer()
      Text(secondText)
    }
  }
}

#Preview(traits: .fixedLayout(width: 375, height: 60)){
  FormRowStaticView(icon: "gear", firstText: "Application", secondText: "Todo")
    .padding()
}
