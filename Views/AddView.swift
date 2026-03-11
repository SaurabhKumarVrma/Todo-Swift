//
//  AddView.swift
//  Todo
//
//  Created by Saurabh on 10/03/26.
//

import SwiftUI

struct AddView: View {
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var listViewModel: ListViewModel
    
    @State var textFieldValue: String = ""
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    func addToTodos() {
        
        if(textFieldValue.count > 2){
            listViewModel.addTodo(title: textFieldValue)
            presentationMode.wrappedValue.dismiss()
        } else {
            alertMessage = "Enter valid todo"
            showAlert = true
        }
        
    }
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Add Todos here", text: $textFieldValue)
                    .padding(.horizontal, 6)
                    .padding(.vertical,10)
                    .background(RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray, lineWidth: 1)
                    )
                    .cornerRadius(12)
                    
                Button(
                    action: addToTodos, label: {
                        Text("save".uppercased())
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(height: 46)
                            .frame(maxWidth: .infinity)
                            .background(Color.accentColor)
                            .cornerRadius(12)
                    }
                ).padding(EdgeInsets(top: 12, leading: 0, bottom: 0, trailing: 0))
                    .alert("Error", isPresented: $showAlert) {
                                Button("OK", role: .cancel) { }
                            } message: {
                                Text(alertMessage)
                            }
                
            }.padding(12)
        }.navigationTitle("Add an Item 🖋️")
    }
}

#Preview {
    NavigationView{
        AddView()
    }.environmentObject(ListViewModel())
    
}
