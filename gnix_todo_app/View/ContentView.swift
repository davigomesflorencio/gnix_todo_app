//
//  ContentView.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
  
  @Environment(\.managedObjectContext) var managedObjectContext
  
  @FetchRequest(entity: Todo.entity(), sortDescriptors: [NSSortDescriptor(keyPath: \Todo.name, ascending: true)]) var todos: FetchedResults<Todo>
  
  @EnvironmentObject var iconSettings: IconNames
  
  @State private var showSettingView: Bool = false
  @State private var showAddTodoView: Bool = false
  @State private var animatingButton: Bool = false
  
  @ObservedObject var theme = ThemeSettings.shared
  var themes :[ThemeModel] = themeData
  
  
  // MARK: - FUNCTIONS
  
  private func deleteTodo(at offsets: IndexSet) {
    for index in offsets {
      let todo = todos[index]
      managedObjectContext.delete(todo)
      
      do {
        try managedObjectContext.save()
      } catch {
        print(error)
      }
    }
  }
  
  private func colorize(priority: String) -> Color {
    switch priority {
    case "High":
      return .pink
    case "Normal":
      return .green
    case "Low":
      return .blue
    default:
      return .gray
    }
  }
  
  var body: some View {
    NavigationView{
      ZStack() {
        List{
          ForEach(todos,id: \.self){item in
            HStack{
              Circle()
                .frame(width: 12,height: 12,alignment: .center)
                .foregroundColor(self.colorize(priority: item.priority ?? "Normal"))
              
              Text(item.name ?? "Uknown")
                .fontWeight(.semibold)
              
              Spacer()
              
              Text(item.priority ?? "Uknown")
                .font(.footnote)
                .foregroundColor(Color(UIColor.systemGray2))
                .padding(3)
                .frame(minWidth: 62)
                .overlay(
                  Capsule().stroke(Color(UIColor.systemGray2),lineWidth: 0.75)
                )
            }
            .padding(.vertical,10)
            
          }
          .onDelete(perform: deleteTodo)
        }
        .navigationBarTitle("To-Do List",displayMode: .inline)
        .navigationBarItems(
          leading: EditButton().accentColor(themes[theme.themeSettings].themeColor),
          trailing: Button{
            showSettingView.toggle()
          }label: {
            Image(systemName: "paintbrush")
              .imageScale(.large)
          }
            .accentColor(themes[theme.themeSettings].themeColor)
            .sheet(isPresented: $showSettingView, content: {
              SettingsView().environmentObject(iconSettings)
            })
        )
        
        if todos.isEmpty{
          EmptyListView()
        }
      }
      .sheet(isPresented: $showAddTodoView, content: {
        AddtodoView().environment(\.managedObjectContext, managedObjectContext)
      })
      .overlay(
        ZStack{
          Group{
            Circle()
              .fill(themes[theme.themeSettings].themeColor)
              .opacity(animatingButton ? 0.2 : 0)
              .frame(width: 68,height: 68,alignment: .center)
            
            Circle()
              .fill(themes[theme.themeSettings].themeColor)
              .opacity(animatingButton ? 0.15 : 0)
              .frame(width: 88,height: 88,alignment: .center)
          }
          
          Button{
            showAddTodoView.toggle()
          }label: {
            Image(systemName: "plus.circle.fill")
              .resizable()
              .scaledToFit()
              .background(Circle().fill(Color("ColorBase")))
              .frame(width: 48,height: 48,alignment: .center)
          }
          .accentColor(themes[theme.themeSettings].themeColor)
          .onAppear(perform: {
            animatingButton.toggle()
          })
        }
          .padding(.bottom,15)
          .padding(.trailing,15)
        ,alignment: .bottomTrailing
      )
    }
    .navigationViewStyle(StackNavigationViewStyle())
  }
}

#Preview {
  ContentView()
}
