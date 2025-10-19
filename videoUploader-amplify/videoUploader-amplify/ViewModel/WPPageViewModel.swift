//
//  WPPageViewModel.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/18/25.
//

import Amplify
import Combine
import Foundation

final class WPPageViewModel: ObservableObject {
    @Published var page: LoadingState<Page> = .idle

    @MainActor
    func fetchPage(id: String) async {
        page = .loading

        let request = GraphQLRequest<String>(
            document: """
                query GetPage($id: ID!) {
                  getPage(id: $id) {
                    id
                    date
                    date_gmt
                    title
                    content
                  }
                }
                """,
            variables: ["id": id],
            responseType: String.self
        )

        do {
            let result = try await Amplify.API.query(request: request)
            
            switch result {
            case .success(let jsonString):
                let data = Data(jsonString.utf8)
                let page = try JSONDecoder().decode(GetPageResponse.self, from: data)
                
                self.page = .loaded(page.getPage)
            case .failure(let error):
                print("WPPageViewModel:- \(error.localizedDescription)")
            }
        } catch {
            print(error.localizedDescription)
        }
    }
}
