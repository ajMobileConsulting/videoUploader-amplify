//
//  PageContent.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/18/25.
//

import SwiftSoup
import SwiftUI

extension PageContent {
    struct Model {
        let div: String
        
        init(content: String) {
            var divContent: String = ""
            do {
                let content = try SwiftSoup.parse(content)
                let div = try content.select("div")
                divContent = try div.text()
            } catch {
                print("Document div error: \(error.localizedDescription)")
            }
            self.div = divContent + " works"
        }
    }
}

struct PageContent: View {
    var content: String
    private var model: Model {
        .init(content: content)
    }
    
    var body: some View {
        Text(model.div)
            .bold()
    }
}

#Preview {
    PageContent(
        content: "<div>Test content creating via graphQL request </div>\n"
    )
}
