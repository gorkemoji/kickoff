//
//  KickoffWidgetLiveActivity.swift
//  KickoffWidget
//
//  Created by Görkem on 01/12/2026.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct LiveActivitiesAppAttributes: ActivityAttributes, Identifiable {
    public typealias LiveDeliveryData = ContentState
    public struct ContentState: Codable, Hashable {}
    var id = UUID()
}

let sharedDefault = UserDefaults(suiteName: "group.com.gorkemoji.kickoff")!

extension LiveActivitiesAppAttributes {
    func prefixedKey(_ key: String) -> String {
        return "\(id)_\(key)"
    }
}

struct KickoffWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LiveActivitiesAppAttributes.self) { context in
            let home = sharedDefault.string(forKey: context.attributes.prefixedKey("homeName")) ?? "Home"
            let away = sharedDefault.string(forKey: context.attributes.prefixedKey("awayName")) ?? "Away"
            let score = sharedDefault.string(forKey: context.attributes.prefixedKey("score")) ?? "0 - 0"

            HStack {
                Text(home)
                Spacer()
                Text(score).font(.title2)
                Spacer()
                Text(away)
            }
            .padding()
            .activityBackgroundTint(.black)
            .foregroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    Text("Kickoff Live")
                }
            } compactLeading: {
                Text("KO")
            } compactTrailing: {
                Text("0-0")
            } minimal: {
                Text("KO")
            }
        }
    }
}