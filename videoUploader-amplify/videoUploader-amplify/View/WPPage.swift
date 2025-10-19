//
//  WPPage.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/18/25.
//

import SwiftUI

struct WPPage: View {
    let id: String
    @StateObject var viewModel: WPPageViewModel = .init()

    var body: some View {
        Group {
            switch viewModel.page {
            case .idle, .loading:
                ProgressView()
            case .loaded(let page):
                VStack {
                    PageHeader(
                        title: page.title ?? "",
                        date: page.date_gmt ?? ""
                    )
                    PageContent(content: page.content ?? "")
                }
            case .error(let string):
                Text(string)
                    .foregroundStyle(Color.red)
            }
        }
        .onAppear {
            Task {
                await viewModel.fetchPage(id: id)
            }
        }
    }
}

#Preview {
    WPPage(id: "5695")
}
