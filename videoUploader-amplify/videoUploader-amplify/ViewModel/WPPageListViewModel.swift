//
//  PageViewModel.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/15/25.
//

import Amplify
import Combine
import Foundation

class WPPageListViewModel: ObservableObject {
    enum State {
        case idle
        case loading
        case loaded([Page])
        case error(String)
    }
    @Published var pages: State = .idle
    
    @MainActor
    func fetchPagesList() async {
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
//            variables: ["id": id],
            responseType: String.self
        )

        do {
            let result = try await Amplify.API.query(request: request)
            switch result {
            case .success(let jsonString):
                let data = Data(jsonString.utf8)
                let page = try JSONDecoder().decode(ListPagesResponse.self, from: data)
                pages = .loaded(page.listPages)
                
            case .failure(let error):
                print(error)
            }
        } catch {
            print(error.localizedDescription)
        }
    }
}
/*
 document: """
     query GetPage {
       getPage(id: 5643) {
         id
         date
         date_gmt
         title
         content
       }
     }
     """
 */
