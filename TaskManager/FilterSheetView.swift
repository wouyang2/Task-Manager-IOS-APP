//
//  FilterSheetView.swift
//  TaskManager
//
//  Created by Kiwi on 2/26/26.
//

import SwiftUI

struct FilterSheetView : View {
    
    @Environment(\.dismiss) var dismiss
    @Binding var categoryFilter : Category?
    
    var body: some View {
        NavigationStack{
            List{
                
                // "All" Filter
                Button {
                    categoryFilter = nil
                    dismiss()
                } label: {
                    HStack{
                        Text("📋")
                        Text("All")
                        Spacer()
                        
                        if categoryFilter == nil {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                        }
                    }
                }
                .foregroundColor(.primary)
                
                // Other Filters
                ForEach(Category.allCases) { c in
                    Button {
                        categoryFilter = c
                        dismiss()
                    } label: {
                        HStack {
                            Text(c.icon)
                            Text(c.rawValue)
                            Spacer()
                            // show a checkmark if this category is currently selected
                            if categoryFilter == c {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .foregroundColor(.primary)
                }
                
            }
            .presentationDetents([.medium, .large])
            .navigationTitle("Filter by Category")
        }
    }
}
