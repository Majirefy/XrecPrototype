//
//  ActivityRecordRowView.swift
//  XrecPrototype
//
//  Created by Majirefy on 2024/12/25.
//

import SwiftUI

struct ActivityRecordRowView: View {
    @Bindable var activity: Activity
    
    @ScaledMetric private var labelWidth = 10
    @ScaledMetric private var labelHeight = 100
    @ScaledMetric private var durationFontSize = 60
    
    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .foregroundStyle(activity.activityType.color)
                .frame(width: labelWidth, height: labelHeight)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.activityType.rawValue)
                    .font(.largeTitle)
                    .bold()
                
                Label("\(activity.startTime.shortFormattedTime) - \(activity.endTime.shortFormattedTime)", systemImage: "clock")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
                
                RatingView(rating: $activity.rating)
                    .padding(.top, 2)
                    .disabled(true)
            }
            
            Spacer()
            
            VStack(alignment: .center, spacing: 0) {
                Text("\(activity.duration)")
                    .font(.system(size: durationFontSize, design: .monospaced))
                    .bold()
                    .minimumScaleFactor(0.5)
                
                Text("min")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 8)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color.clear)
        .clipShape(RoundedRectangle(cornerRadius: labelWidth / 2, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: labelWidth / 2, style: .continuous)
                .stroke(activity.activityType.color, lineWidth: 2)
        }
        .contentShape(Rectangle())
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    ActivityRecordRowView(activity: Activity())
        .padding()
}
