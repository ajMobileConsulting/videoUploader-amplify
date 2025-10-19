//
//  PageResponse.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/15/25.
//

import Foundation

struct GetPageResponse: Codable {
    let getPage: Page
}

struct ListPagesResponse: Codable {
    let listPages: [Page]
}
