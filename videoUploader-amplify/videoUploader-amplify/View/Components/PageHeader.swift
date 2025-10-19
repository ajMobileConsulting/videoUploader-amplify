//
//  PageHeader.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/17/25.
//

import SwiftUI

struct PageHeader: View {
    let title: String
    let date: String // GMT should be users time
    private var displayDate: String {
        date.formattedISODate()
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title)
            
            Text("Published | \(displayDate)")
                .font(.caption)
        }
        .padding()
        
    }
}

#Preview {
    PageHeader(
        title: "Hello, World!",
        date: "2025-10-18T00:30:13"
    )
}
