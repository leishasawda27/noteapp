//
//  ContentView.swift
//  noteapp
//
//  Created by students on 17/12/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(items){item in
                    Text(item.title)
                }
            }
            .navigationTitle("Grocery List")
            .toolbar{
                if items.isEmpty{
                    ToolbarItem (placement: .topBarTrailing){
                        Button{
                            //nothing
                        } label: {
                            Image(systemName: "carrot")
                        }
                    }
                }
            }
            .overlay{
                if items.isEmpty{
                    ContentUnavailableView("Empty Cart",systemImage: "cart.circle",description: Text("Add some items to shopping list!"))
                }
            }
        }
    }
}
#Preview("Second List"){
    return ContentView()
    }


#Preview("First List") {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
