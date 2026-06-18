//
//  ContentView.swift
//  InputBoxNativeCustum
//
//  Created by TS2 on 6/10/26.
//

import SwiftUI

struct ContentView: View {
    @State var username = ""
    @State var password = ""
    @State var fname: String = ""
    @State var lname: String = ""
    //stateObject use for call api-- state obj hold events
    @StateObject var countryViewModelVar: CountryViewModel = .init()

    // Helper to convert Binding<String> to Binding<String?> expected by CustumInputBoxComp
//    private func toOptional(_ binding: Binding<String>) -> Binding<String?> {
//        Binding<String?>(
//            get: { binding.wrappedValue },
//            set: { binding.wrappedValue = $0 ?? "" }
//        )
//    }

    var body: some View {
        VStack(spacing: 16) {
            // Native inputs
            VStack(spacing: 8) {
                NativeInputBoxComp(textVar: $username, placeholderVar: "Username")
                NativeInputBoxComp(textVar: $password, placeholderVar: "Password")
                NativeInputBoxComp(textVar: $fname, placeholderVar: "First name")
                NativeInputBoxComp(textVar: $lname, placeholderVar: "Last name")
            }
            .padding(.top, 30)

            // Custom inputs that expect Binding<String?>
            VStack(spacing: 8) {
                CustumInputBoxComp(username:$username, systemImgVar: "platter.filled.top.iphone")
                CustumInputBoxComp(username: $password)
            }
            
            if countryViewModelVar.countryCode.isEmpty {
                HStack {
                    ProgressView()
                    Text("Loading countries…")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.red.opacity(0.1))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.red.opacity(0.3), lineWidth: 1)
                )
            } else {
                // countryCode is [[String: String]] (array of one-key dictionaries). Flatten to pairs and sort.
                let countryPairs: [(String, String)] = countryViewModelVar.countryCode.compactMap { dict in
                    guard let (code, name) = dict.first else { return nil }
                    return (code, name)
                }.sorted { lhs, rhs in
                    lhs.0 < rhs.0
                }

                Picker("Country", selection: $countryViewModelVar.selectedCountryVar) {
                    ForEach(countryPairs, id: \.0) { pair in
                        Text("\(pair.0) - \(pair.1)").tag(pair.0)
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.red.opacity(0.15))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.red, lineWidth: 1)
                )
            }

            Spacer()
        }//close vstack
        .padding()
        
        .onAppear{
            Task {
                do{
                    countryViewModelVar.countryCode = try await countryViewModelVar.getCountryNames()
                }catch{
                    
                }
                }
               
             }
            }
         
       
}

#Preview {
    ContentView()
}
