//
//  HeaderWithLoading.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//


import SwiftUI

struct HeaderWithLoading: View {
    @Binding var isLoading: Bool
    
    let text: String
    
    var body: some View {
        HStack {
            Text(text)
            Spacer()
            if isLoading {
                ProgressView()
            }
        }
    }
}