//
//  WPPage.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/17/25.
//

import SwiftUI

struct WPPageList: View {
    @StateObject var viewModel: WPPageListViewModel = .init()

    var body: some View {
        Group {
            switch viewModel.pages {
            case .idle, .loading:
                ProgressView()
            case .loaded(let pages):
                List(pages, id: \.id) { page in
                    NavigationLink(destination: {
                        WPPage(id: String(page.id ?? 0))
                    }, label: {
                        Text(page.title ?? "")
                    })

                }
            case .error(let string):
                Text(string)
                    .foregroundStyle(Color.red)
            }
        }
        .onAppear {
            Task {
                await viewModel.fetchPagesList()
            }
        }
    }
}

#Preview {
    WPPageList()
}
