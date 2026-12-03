//
//  AppCopyright.swift
//  PrimePickApp
//

import Foundation

/// このアプリの著作権表示（設定とライセンスの画面に出す）
///
/// 年と名義はリポジトリの `LICENSE` と同じにする。App Store の著作権表示
/// （`AppStore/metadata/shared.json` の `copyright`）を設定するときも、これと同じ文字にする
enum AppCopyright {
    /// 著作権表示（© と最初に公開した年、名義）。どの言語でも訳さない
    static let notice = "© 2024 Takumi Muraishi"

    /// 権利を留保する旨まで書いた表示。どの言語でも訳さない
    static let noticeWithRightsReserved = "\(notice). All rights reserved."
}
