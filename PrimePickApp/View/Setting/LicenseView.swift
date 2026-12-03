//
//  LicenseView.swift
//  PrimePickApp
//

import LicenseList
import SwiftUI

/// 設定画面から開く、このアプリの著作権表示と、利用している OSS のライセンス一覧
struct LicenseView: View {
    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            List {
                // このアプリ自身の権利を先に書き、ほかの人が作った OSS のライセンスと分ける
                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(verbatim: AppCopyright.noticeWithRightsReserved)
                            .accessibilityIdentifier("licenses_copyright")

                        Text("The contents of this app may not be copied or redistributed without permission.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text("Copyright")
                }

                Section {
                    ForEach(Library.libraries, id: \.name) { library in
                        NavigationLink {
                            LicenseDetailView(library: library)
                        } label: {
                            Text(library.name)
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(.clear)
        }
        .navigationTitle("Licenses")
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// ライブラリ 1 件分のライセンス本文を表示する詳細画面
private struct LicenseDetailView: View {
    let library: Library

    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let url = library.url {
                        Link(url.absoluteString, destination: url)
                            .font(.footnote)
                    }

                    if library.licenseBody.isEmpty {
                        Text("License text not found")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(library.licenseBody)
                            .font(.footnote.monospaced())
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding()
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding()
            }
        }
        .navigationTitle(library.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LicenseView()
    }
}
