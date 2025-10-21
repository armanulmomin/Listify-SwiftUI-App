//
//  DestinationListingView.swift
//  Listify
//
//  Created by Arman on 21/10/25.
//

import SwiftData
import SwiftUI

struct DestinationListingView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: [SortDescriptor(\Destination.priority, order: .reverse),
                  SortDescriptor(\Destination.name)]) var destination: [Destination]
    var body: some View {
        List{
            ForEach(destination){ destination in
                NavigationLink(value: destination){
                    VStack{
                        Text(destination.name)
                            .font(.headline)
                        
                        Text(destination.date.formatted(date: .long, time: .shortened))
                        
                    }
                }
                
                
            }
            .onDelete(perform: deleteDestination)
        }
    }
    
    init(sort: SortDescriptor<Destination>) {
        _destination = Query(sort: [sort])
    }
    
    func deleteDestination(_ indexSet: IndexSet){
        for index in indexSet {
            let destination = destination[index]
            modelContext.delete(destination)
        }
    }
}

#Preview {
    DestinationListingView(sort: SortDescriptor(\Destination.name))
}
