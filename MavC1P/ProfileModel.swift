//
//  ProfileModel.swift
//  MavC1P
//
//  Created by 백인하 on 4/15/26.
//

import SwiftUI
import SwiftData

@Model
class ProfileModel {
    var nickname: String
    var colorHex: String        // Color → HEX String으로 저장
    var imageData: Data?        // UIImage → Data로 저장
    var imageName: String?      // 프리셋 이미지 이름 저장 (심볼1~5)

    init(nickname: String = "",
         colorHex: String = "#0000FF",
         imageData: Data? = nil,
         imageName: String? = nil) {
        self.nickname = nickname
        self.colorHex = colorHex
        self.imageData = imageData
        self.imageName = imageName
    }
}

// MARK: - Color ↔ HEX 변환 헬퍼
extension Color {

    func toHex() -> String {
        let uiColor = UIColor(self)
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        uiColor.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X",
                      Int(r * 255),
                      Int(g * 255),
                      Int(b * 255))
    }

    static func fromHex(_ hex: String) -> Color {
        var hexStr = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexStr = hexStr.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexStr).scanHexInt64(&rgb)
        return Color(
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}
