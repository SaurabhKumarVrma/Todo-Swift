//
//  ListRowView.swift
//  Todo
//
//  Created by Saurabh on 10/03/26.
//

import SwiftUI

struct ListRowView: View {
    
    let  item:ItemModel
    
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor( !item.isCompleted ? Color.red :Color.green)
            Text(item.title)
            Spacer()
        }
    }
}

#Preview {
    
    var item1 = ItemModel(title: "This is preview 1", isCompleted: true)
    var item2 = ItemModel(title: "This is preview 2", isCompleted: false)
    
    Group{
        ListRowView(item: item1)
        ListRowView(item: item2)
    }
}
