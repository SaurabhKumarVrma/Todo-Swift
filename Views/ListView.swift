//
//  ListView.swift
//  Todo
//
//  Created by Saurabh on 09/03/26.
//

import SwiftUI

struct ListView: View {
    
    @EnvironmentObject var listViewModel: ListViewModel
    
   
    
    var body: some View {
        ZStack {
            if listViewModel.items.isEmpty {
                NoItemView()
                    .transition(AnyTransition.opacity.animation(.easeInOut))
            } else {
                List {
                    
                    ForEach(listViewModel.items) { item in
                        ListRowView(item: item)
                            .onTapGesture {
                                withAnimation(.linear) {
                                    listViewModel.updateItem(item: item)
                                }
                            }
                    }
                    .onDelete(perform: listViewModel.onDeleteItem)
                    .onMove(perform: listViewModel.onMoveItem)
                    
                }
            }
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Todo List 📝")
            .navigationBarItems(
                leading: EditButton(),
                trailing: NavigationLink("Add", destination: AddView())
            )
    }
}

#Preview {
    NavigationView{
        ListView()
    }.environmentObject(ListViewModel())
    
}


