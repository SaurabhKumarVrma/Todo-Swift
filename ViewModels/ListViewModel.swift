//
//  ListViewModel.swift
//  Todo
//
//  Created by Saurabh on 10/03/26.
//

import Foundation
import SwiftUI
import Combine



class ListViewModel: ObservableObject {
    
    @Published var items: [ItemModel] = [] {
        didSet {
            saveData()
        }
    }
    let item_keys: String = "item_list_Keys"
    
    init() {
        getItem()
    }
    
    func getItem() {
        
//      let itemsList =  [
//            ItemModel(title: "This is First Item", isCompleted: true),
//            ItemModel(title: "This is Secnod Item", isCompleted: false),
//            ItemModel(title: "This is Third Item", isCompleted: true),
//            ItemModel(title: "This is Fourth Item", isCompleted: false),
//        ]
//        
//        items.append(contentsOf: itemsList)
        
        guard
            let data = UserDefaults.standard.data(forKey: item_keys),
            let savedItems = try? JSONDecoder().decode([ItemModel].self, from: data)
        else {return}
        
        self.items = savedItems
    }
    
    func onDeleteItem(indexSet: IndexSet){
        items.remove(atOffsets: indexSet)
    }

    func onMoveItem(from source: IndexSet, toOffset destination: Int){
        items.move(fromOffsets: source, toOffset: destination)
    }
    
    func addTodo(title: String){
        let newItem = ItemModel(title: title, isCompleted: false)
        items.append(newItem)
    }
    
    func updateItem(item:ItemModel){
//        if let index = items.firstIndex(where: { <#ItemModel#> in
//            <#code#>
//        }) {
//
//        }
        
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            items[index] = item.updateIsCompleted()
        }
    }
    
    func saveData(){
        if let encodedData = try? JSONEncoder().encode(items){
            UserDefaults.standard.set(encodedData, forKey: item_keys)
        }
    }
    
}
