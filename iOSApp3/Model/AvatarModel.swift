//
//  AvatarModel.swift
//  iOSApp3
//
//  Created by Mac User on 2025-10-25.
//

import Foundation

import Foundation

/// AvatarModel for DiceBear v9 "adventurer" style
struct AvatarModel: Identifiable, Codable, Equatable {
    var id = UUID()
    var gender: String            // "male" or "female"
    var seed: String              // deterministic seed
    var hair: String              // adventurer hair variants (variant01..variant04)
    var eyes: String              // adventurer eyes variants (variant01..variant09)
    var eyebrows: String         // adventurer eyebrows variants (variant01..variant06)
    var mouth: String            // adventurer mouth variants (variant01..variant06)
    var skinColor: String        // variant01..variant04
    var accessories: String      // "none" or variant01..variant05
    var facialHair: String       // "none" or variant01..variant04 (applies to male)

    static func defaultAvatar() -> AvatarModel {
        AvatarModel(
            gender: "male",
            seed: UUID().uuidString.replacingOccurrences(of: "-", with: ""),
            hair: "variant01",
            eyes: "variant01",
            eyebrows: "variant01",
            mouth: "variant01",
            skinColor: "variant01",
            accessories: "none",
            facialHair: "none"
        )
    }
}

