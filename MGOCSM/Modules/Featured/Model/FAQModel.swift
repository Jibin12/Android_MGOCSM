//
//  FAQModel.swift
//  MGOCSM
//
//  Created by Ai on 03/05/25.
//

struct FAQList: Codable {
    let source: String?
    let faq: [FAQModel]?
}

struct FAQModel: Codable {
    let id: Int?
    let title: String?
    let sections: [FAQData]?
}

struct FAQData: Codable {
    let heading: String?
    let points: [String]?
    let references: [String]?
}
