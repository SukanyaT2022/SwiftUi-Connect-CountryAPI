//
//  NativeInputBoxComp.swift
//  InputBoxNativeCustum
//
//  Created by TS2 on 6/10/26.
//

import SwiftUI

struct NativeInputBoxComp: View {
    //when we use component as child and use in parent view --in child we use @binding - in parent we uses state- binding when user type everyhting in box change
    @Binding var textVar : String
//    below it can have value or no value
    @State var placeholderVar : String? = ""
        var body: some View {
            VStack {
                TextField(placeholderVar ?? "", text: $textVar)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
//                Text("Hello \(username)")
            }
        
        }
}

#Preview {
//    .contstant use for binding only
    NativeInputBoxComp(textVar:
            .constant(""),placeholderVar: "")
}
