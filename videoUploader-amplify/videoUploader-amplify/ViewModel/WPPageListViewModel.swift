//
//  WPPageListViewModel.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/15/25.
//

import Amplify
import Combine
import Foundation

class WPPageListViewModel: ObservableObject {
   
    @Published var pages: LoadingState<[Page]> = .idle
    
    @MainActor
    func fetchPagesList() async {
        pages = .loading
        let request = GraphQLRequest<String>(
            document: """
                query ListPages {
                    listPages {
                      content
                      date
                      date_gmt
                      id
                      status
                      title
                    }
                }
                """,
            responseType: String.self
        )

        do {
            let result = try await Amplify.API.query(request: request)
            switch result {
            case .success(let jsonString):
                let data = Data(jsonString.utf8)
                let pages = try JSONDecoder().decode(ListPagesResponse.self, from: data)
                self.pages = .loaded(pages.listPages)
                
            case .failure(let error):
                print(error)
            }
        } catch {
            print(error.localizedDescription)
        }
    }
}
