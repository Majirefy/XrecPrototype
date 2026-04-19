//
//  RatingView.swift
//  XrecPrototype
//
//  Created by Majirefy on 2024/12/25.
//

import SwiftUI

struct RatingView: View {
    @Binding var rating: Int
    
    var label = ""
    
    var maximumRating = 5
    
    var offImage: Image?
    var onImage = Image(systemName: "heart.fill")
    
    var offColor = Color.gray
    var onColor = Color.red
    
    var body: some View {
        HStack(spacing: 8) {
            if !label.isEmpty {
                Text(label)
                    .font(.headline)
            }
            
            ForEach(1...maximumRating, id: \.self) { number in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        rating = number
                    }
                } label: {
                    image(for: number)
                        .symbolVariant(number > rating ? .slash : .none)
                        .foregroundStyle(number > rating ? offColor : onColor)
                        .font(.title2)
                        .accessibilityLabel("\(number) out of \(maximumRating) stars")
                }
                .buttonStyle(.plain)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(label.isEmpty ? "Rating" : label)
        .accessibilityValue("\(rating) out of \(maximumRating)")
    }
    
    private func image(for number: Int) -> Image {
        if number > rating {
            offImage ?? onImage
        } else {
            onImage
        }
    }
}

#Preview {
    RatingView(rating: .constant(4))
        .padding()
}
