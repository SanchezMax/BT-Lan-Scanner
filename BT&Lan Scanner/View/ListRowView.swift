//
//  ListRowView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//


import SwiftUI

struct ListRowView: View {
    let primaryText: String
    let secondaryText: String
    let bottomLeadingText: String
    let bottomTrailingText: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(primaryText)
                .font(.headline)
            
            Text(secondaryText)
                .font(.caption)
                .foregroundStyle(.secondary)
            
            HStack {
                Text(bottomLeadingText)
                Spacer()
                Text(bottomTrailingText)
            }
            .font(.callout)
        }
    }
}