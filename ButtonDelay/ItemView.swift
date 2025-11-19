//
//  ItemView.swift
//  ButtonDelay
//
//  Created by Phuah Yee Keat on 19/11/2025.
//

import SwiftUI

struct ItemView: View {
    @Environment(\.dismiss) var dismiss
    @State var item : Item
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                    Text(item.timestamp!, formatter: itemFormatter)
                }
                
                Section {
                    NavigationLink {
                        ListPickerView()
                    } label: {
                        Text("Select List")
                    }
                } header: { Text("Details") }
            }.toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel", systemImage: "xmark", role: .cancel) {
                        dismiss()
                    }.labelStyle(.iconOnly).accessibilityIdentifier("cancel_button")
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save", systemImage: "checkmark", role: .confirm) {
                        dismiss()
                    }.labelStyle(.iconOnly).accessibilityIdentifier("save_button")
                }
            }
        }
    }
}
