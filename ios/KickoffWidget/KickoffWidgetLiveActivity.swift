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

extension Color {
    init(hex: String) {
        let cleanHex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleanHex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch cleanHex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 148, 214, 42)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}

struct KickoffWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LiveActivitiesAppAttributes.self) { context in
            let matchId = sharedDefault.string(forKey: context.attributes.prefixedKey("matchId")) ?? ""
            let leagueName = sharedDefault.string(forKey: context.attributes.prefixedKey("leagueName")) ?? "KICKOFF"
            let homeName = sharedDefault.string(forKey: context.attributes.prefixedKey("homeName")) ?? "Home"
            let awayName = sharedDefault.string(forKey: context.attributes.prefixedKey("awayName")) ?? "Away"
            let homeAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("homeAbbr")) ?? "HOME"
            let awayAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("awayAbbr")) ?? "AWAY"
            let homeColorHex = sharedDefault.string(forKey: context.attributes.prefixedKey("homeColor")) ?? "94D62A"
            let awayColorHex = sharedDefault.string(forKey: context.attributes.prefixedKey("awayColor")) ?? "94D62A"
            let homeScore = sharedDefault.string(forKey: context.attributes.prefixedKey("homeScore")) ?? "0"
            let awayScore = sharedDefault.string(forKey: context.attributes.prefixedKey("awayScore")) ?? "0"
            let statusLabel = sharedDefault.string(forKey: context.attributes.prefixedKey("statusLabel")) ?? "LIVE"
            let lastEvent = sharedDefault.string(forKey: context.attributes.prefixedKey("lastEvent")) ?? ""
            let homeLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("homeLogo")) ?? ""
            let awayLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("awayLogo")) ?? ""
            let periodStartedAtStr = sharedDefault.string(forKey: context.attributes.prefixedKey("periodStartedAt")) ?? ""

            let displayLeague = (leagueName.isEmpty || leagueName.uppercased() == "LEAGUE" || leagueName.uppercased() == "LIVE NOW") ? "KICKOFF" : leagueName

            VStack(spacing: 12) {
                HStack {
                    Text(displayLeague.uppercased())
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(Color(red: 148/255, green: 214/255, blue: 42/255))
                        .lineLimit(1)
                    Spacer()
                    if #available(iOS 16.2, *), context.isStale {
                        Text("Tap to refresh")
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.orange)
                    } else if !periodStartedAtStr.isEmpty, let startDate = ISO8601DateFormatter().date(from: periodStartedAtStr) {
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
                                .fill(Color(hex: homeColorHex))
                                .frame(width: 36, height: 36)
                                .overlay(Text(homeAbbr.prefix(3)).font(.caption2).bold().foregroundColor(.white))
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
                                .fill(Color(hex: awayColorHex))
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

                if !lastEvent.isEmpty {
                    Text(lastEvent)
                        .font(.caption2)
                        .foregroundColor(Color(red: 148/255, green: 214/255, blue: 42/255))
                        .lineLimit(1)
                }
            }
            .padding(16)
            .activityBackgroundTint(Color.black)
            .foregroundColor(.white)
            .widgetURL(URL(string: "kickoff://match_detail?matchId=\(matchId)"))
        } dynamicIsland: { context in
            let homeAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("homeAbbr")) ?? "HOME"
            let awayAbbr = sharedDefault.string(forKey: context.attributes.prefixedKey("awayAbbr")) ?? "AWAY"
            let homeColorHex = sharedDefault.string(forKey: context.attributes.prefixedKey("homeColor")) ?? "94D62A"
            let awayColorHex = sharedDefault.string(forKey: context.attributes.prefixedKey("awayColor")) ?? "94D62A"
            let homeScore = sharedDefault.string(forKey: context.attributes.prefixedKey("homeScore")) ?? "0"
            let awayScore = sharedDefault.string(forKey: context.attributes.prefixedKey("awayScore")) ?? "0"
            let statusLabel = sharedDefault.string(forKey: context.attributes.prefixedKey("statusLabel")) ?? "LIVE"
            let lastEvent = sharedDefault.string(forKey: context.attributes.prefixedKey("lastEvent")) ?? ""
            let homeLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("homeLogo")) ?? ""
            let awayLogoPath = sharedDefault.string(forKey: context.attributes.prefixedKey("awayLogo")) ?? ""

            return DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    HStack(spacing: 6) {
                        if !homeLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: homeLogoPath) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 24)
                        } else {
                            Circle()
                                .fill(Color(hex: homeColorHex))
                                .frame(width: 24, height: 24)
                        }
                        Text(homeAbbr.prefix(3))
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                }

                DynamicIslandExpandedRegion(.trailing) {
                    HStack(spacing: 6) {
                        Text(awayAbbr.prefix(3))
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        if !awayLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: awayLogoPath) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 24)
                        } else {
                            Circle()
                                .fill(Color(hex: awayColorHex))
                                .frame(width: 24, height: 24)
                        }
                    }
                }

                DynamicIslandExpandedRegion(.center) {
                    VStack(spacing: 2) {
                        Text("\(homeScore) - \(awayScore)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text(statusLabel)
                            .font(.caption2)
                            .foregroundColor(Color(red: 148/255, green: 214/255, blue: 42/255))
                    }
                }

                DynamicIslandExpandedRegion(.bottom) {
                    if !lastEvent.isEmpty {
                        Text(lastEvent)
                            .font(.caption2)
                            .foregroundColor(Color(red: 148/255, green: 214/255, blue: 42/255))
                            .lineLimit(1)
                    }
                }
            } compactLeading: {
                HStack(spacing: 4) {
                    if !homeLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: homeLogoPath) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                    } else {
                        Circle()
                            .fill(Color(hex: homeColorHex))
                            .frame(width: 18, height: 18)
                    }
                    Text(homeScore)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            } compactTrailing: {
                HStack(spacing: 4) {
                    Text(awayScore)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    if !awayLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: awayLogoPath) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                    } else {
                        Circle()
                            .fill(Color(hex: awayColorHex))
                            .frame(width: 18, height: 18)
                    }
                }
            } minimal: {
                Text("\(homeScore)-\(awayScore)")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(Color(red: 148/255, green: 214/255, blue: 42/255))
            }
        }
    }
}
