//
//  ShhimoModel.swift
//  MGOCSM
//
//  Created by Ai on 04/08/25.
//

struct ShhimoModel: Codable {
    let heading: String?
    let prayers: [ShimoPrayerModel]?
}

struct ShimoPrayerModel: Codable {
    let title: String?
    let prayer: String?
}
