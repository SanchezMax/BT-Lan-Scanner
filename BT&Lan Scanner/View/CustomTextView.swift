//
//  CustomTextView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

import SwiftUI

struct CustomTextView: View {
    let description: String
    let value: String
    
    init(_ description: String, _ value: String) {
        self.description = description
        self.value = value
    }
    
    var body: some View {
        HStack {
            Text(description)
            Spacer()
            Text(value)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
    }
}
