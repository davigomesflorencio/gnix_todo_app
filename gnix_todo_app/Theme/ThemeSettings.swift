//
//  ThemeSettings.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI
import Combine

final public class ThemeSettings : ObservableObject {
  
  @Published public var themeSettings : Int =  UserDefaults.standard.integer(forKey: "Theme"){
    didSet{
      UserDefaults.standard.set(themeSettings, forKey: "Theme")
    }
  }
  
  private init(){}
  public static let shared = ThemeSettings()
}
