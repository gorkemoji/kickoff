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
            let matchId = sharedDefault.string(forKey: context.attributes.prefixedKey("matchId")) ?? ""
            let leagueName = sharedDefault.string(forKey: context.attributes.prefixedKey("leagueName")) ?? "LEAGUE"
            let homeName = sharedDefault.string(forKey: context.attributes.prefixedKey("homeName")) ?? "Home"
            let awayName = sharedDefault.string(forKey: context.attributes.prefixedKey("awayName")) ?? "Away"
            let homeAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("homeAbbr")) ?? "HOME"
            let awayAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("awayAbbr")) ?? "AWAY"
            let homeScore = sharedDefault.string(forKey: context.attributes.prefixedKey("homeScore")) ?? "0"
            let awayScore = sharedDefault.string(forKey: context.attributes.prefixedKey("awayScore")) ?? "0"
            let statusLabel = sharedDefault.string(forKey: context.attributes.prefixedKey("statusLabel")) ?? "LIVE"
            let lastEvent = sharedDefault.string(forKey: context.attributes.prefixedKey("lastEvent")) ?? ""
            let homeLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("homeLogo")) ?? ""
            let awayLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("awayLogo")) ?? ""
            let periodStartedAtStr = sharedDefault.string(forKey: context.attributes.prefixedKey("periodStartedAt")) ?? ""

            VStack(spacing: 12) {
                HStack {
                    Text(leagueName.uppercased())
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.gray)
                        .lineLimit(1)
                    Spacer()
                    if !periodStartedAtStr.isEmpty, let startDate = ISO8601DateFormatter().date(from: periodStartedAtStr) {
                        Text(timerInterval: startDate...startDate.addingTimeInterval(5400), countsDown: false)
                            .font(.caption2)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    } else {
                        Text(statusLabel)
                            .font(.caption2)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }
                }

                HStack(alignment: .center) {
                    VStack(spacing: 4) {
                        if !homeLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: homeLogoPath) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 36, height: 36)
                        } else {
                            Circle()
                                .fill(Color.orange)
                                .frame(width: 36, height: 36)
                                .overlay(Text(homeAbbr.prefix(3)).font(.caption2).bold().foregroundColor(.black))
                        }
                        Text(homeName)
                            .font(.footnote)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)

                    VStack(spacing: 2) {
                        Text("\(homeScore) - \(awayScore)")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }

                    VStack(spacing: 4) {
                        if !awayLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: awayLogoPath) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 36, height: 36)
                        } else {
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 36, height: 36)
                                .overlay(Text(awayAbbr.prefix(3)).font(.caption2).bold().foregroundColor(.white))
                        }
                        Text(awayName)
                            .font(.footnote)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)
                }

                if context.isStale {
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.caption2)
                            .foregroundColor(.yellow)
                        Text("Tap to update")
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.yellow)
                    }
                } else if !lastEvent.isEmpty {
                    Text(lastEvent)
                        .font(.caption2)
                        .foregroundColor(Color.green)
                        .lineLimit(1)
                }
            }
            .padding(16)
            .activityBackgroundTint(Color.black)
            .foregroundColor(.white)
            .widgetURL(URL(string: "kickoff://match_detail?matchId=\(matchId)"))
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    Text("Kickoff Live Match")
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