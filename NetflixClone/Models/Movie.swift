//
//  Movie.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 16.04.2026.
//
import Foundation

struct Movie: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let imageName: String
    let year: String
    let duration: String
    let match: Int
    let description: String
    let categories: [String]
    var isInMyList: Bool = false
}
