//
//  TodoApp.swift
//  Todo
//
//  Created by Saurabh on 09/03/26.
//

import SwiftUI

@main
struct TodoApp: App {
    
  @StateObject  var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationView{
                ListView()
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .environmentObject(listViewModel)
        }
    }
}
