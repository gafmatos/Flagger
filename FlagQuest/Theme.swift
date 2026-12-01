//
//  Theme.swift
//  FlagQuest
//
//  Created by Gabriel Matos on 29/11/26.
//

import SwiftUI

extension Color {
    static let fqBackground = Color(hex: 0xF4F3EF)
    static let fqInk        = Color(hex: 0x14182B)
    static let fqMuted      = Color(hex: 0x5B6070)
    static let fqAccent     = Color(hex: 0x2B50D6)
    static let fqAccentSoft = Color(hex: 0xE4E9FB)
    static let fqBorder     = Color(hex: 0xE3E1DA)
    static let fqCorrect    = Color(hex: 0x1F7A4D)
    static let fqWrong      = Color(hex: 0xC2412D)

    init(hex: UInt) {
        self.init(red:   Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue:  Double(hex & 0xFF) / 255)
    }
}
