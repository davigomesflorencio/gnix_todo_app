//
//  AddtodoView.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI
import CoreData

struct AddtodoView: View {
  
  @Environment(\.managedObjectContext) var managedObjectContext
  @Environment(\.presentationMode) var presentationMode
  
  @State private var newToDo: String = ""
  @State private var priority:String = ""
  
  let priorities: [String] = ["Low", "Medium", "High"]
  
  @State private var errorShowing: Bool = false
  @State private var errorTitle: String = ""
  @State private var errorMessage: String = ""
  
  // THEME
  
  @ObservedObject var theme = ThemeSettings.shared
  var themes: [ThemeModel] = themeData
  
  var body: some View {
    NavigationView{
      VStack{
        VStack(alignment: .leading, spacing: 20){
          TextField("Todo", text: $newToDo)
            .padding()
            .background(Color(UIColor.tertiarySystemFill))
            .cornerRadius(9)
            .font(.system(size: 24, weight: .bold, design: .default))
          
          // MARK: - TODO PRIORITY
          Picker("Priority", selection: $priority) {
            ForEach(priorities, id: \.self) {
              Text($0)
            }
          }
          .pickerStyle(SegmentedPickerStyle())
          
          Button{
            if newToDo != "" {
              let todo = Todo(context: self.managedObjectContext)
              todo.name = newToDo
              todo.priority = priority
              do{
                try managedObjectContext.save()
              }catch {
                print(error)
              }
            }else{
              errorShowing = true
              errorTitle = "Invalid Name"
              errorMessage = "Make sure to enter something for\nthe new todo item."
              return
            }
            presentationMode.wrappedValue.dismiss()
          }label: {
            Text("Save")
              .font(.system(size: 24,weight: .bold,design: .rounded))
              .padding()
              .frame(minWidth: 0,maxWidth: .infinity)
              .background(themes[theme.themeSettings].themeColor)
              .cornerRadius(9)
              .foregroundColor(.white)
          }
          
        }
        .padding(.horizontal)
        .padding(.vertical,30)
        
        Spacer()
      }
      .navigationBarTitle("New Todo",displayMode: .inline)
      .navigationBarItems(
        trailing:Button{
          presentationMode.wrappedValue.dismiss()
        }label: {
          Image(systemName: "xmark")
        }
      )
      .alert(isPresented: $errorShowing){
        Alert(title: Text(errorTitle),
              message: Text(errorMessage),
              dismissButton: .default(Text("OK")))
      }
      
    }
    .accentColor(themes[theme.themeSettings].themeColor)
    .navigationViewStyle(StackNavigationViewStyle())
  }
}

#Preview {
  AddtodoView()
}
