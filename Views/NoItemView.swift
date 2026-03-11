//
//  NoItemView.swift
//  Todo
//
//  Created by Saurabh on 11/03/26.
//

import SwiftUI

struct NoItemView: View {
    
    @State var animate: Bool = false
    let secnodaryAccentColor = Color("SecnodaryAccentColor")
    
    func addAnimation(){
        guard !animate else {return}
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5){
            withAnimation(
                Animation.easeInOut(duration: 2.0).repeatForever()
            ){
                animate.toggle()
            }
        }
    }
    
    var body: some View {
        ScrollView{
            VStack(spacing: 10) {
                Text("There is No Item in list")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Click Add button to Add Item in List")
                
                NavigationLink(destination: AddView(), label: {
                    Text("Add Todo 🍾")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(animate ? secnodaryAccentColor : Color.accentColor)
                        .cornerRadius(12)
                        .padding(EdgeInsets(top: 20, leading: 0, bottom: 0, trailing: 0 ))
//                        .scaleEffect(animate ? 0.8 : 0.6)
                })
                .padding(.horizontal, animate ? 30 : 90)
                .shadow(color: animate ? secnodaryAccentColor.opacity(0.7) : Color.accentColor.opacity(0.7),
                        radius: animate ? 30 : 15,
                        x: 0,
                        y: animate ? 20 : 10
                )
                .scaleEffect(animate ? 1.2 : 1.0)
                .offset(y: animate ? -7 : 0)
            }
            .frame(maxWidth: 400)
            .multilineTextAlignment(.center)
            .padding(40)
            .onAppear(perform: addAnimation)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    NavigationView {
        NoItemView()
    }
     .navigationTitle("Todo")
    
}
