//
//  EditDestinationView.swift
//  Listify
//
//  Created by Arman on 21/10/25.
//

import SwiftUI
import SwiftData

struct EditDestinationView: View {
    @Bindable var destination: Destination
    var body: some View {
        Form{
            TextField("Name", text: $destination.name)
            TextField("Details", text: $destination.details, axis: .vertical)
            DatePicker("Date", selection: $destination.date)
            
            Section("Priority"){
                Picker("Priority", selection: $destination.priority){
                    Text("Normal").tag(1)
                        
                    Text("Important").tag(2)
                }
                .pickerStyle(.segmented)
            }
        }
        .navigationTitle("Edit List")
        .navigationBarTitleDisplayMode(.inline)
       
    }
}

#Preview {
    do{
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Destination.self, configurations: config)
        let example = Destination(name: "Example Destination", details: "Example Details")
        
        return EditDestinationView(destination: example)
                   .modelContainer(container)
    } catch {
        fatalError("Failed to create model container")
    }
    
}
