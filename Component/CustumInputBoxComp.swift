//
//  CustumInputBoxComp.swift
//  InputBoxNativeCustum
//
//  Created by TS2 on 6/10/26.
//

import SwiftUI

struct CustumInputBoxComp: View {
    //binding variable to know when it update - it can be change in parent
    //state it can not be chnage from parent/
    //also bind when use variable put $ aat the front of variable
 @Binding var username: String
 var systemImgVar: String = ""
    
    var body: some View {
        
        HStack{
            TextField("Username", text: $username)
                .padding()
//                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                
            Image(systemName: systemImgVar)
                .resizable()
                .frame(width: 30, height: 30)
                .padding()
        }
       
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.blue, lineWidth: 2)
        )
        .padding(16)
            
    }
}

#Preview {
    CustumInputBoxComp(username: .constant(""))
}
