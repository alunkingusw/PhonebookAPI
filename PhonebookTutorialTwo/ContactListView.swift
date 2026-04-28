//
//  ContactListView.swift
//  PhonebookTutorial


import SwiftUI

struct ContactListView: View {
    @ObservedObject var contact:Contact
    
    var body: some View {
        
        VStack{
            Text(contact.name)
            Text(contact.phoneNumber)
        }
    }
}

#Preview {
    ContactListView(contact:Contact(
        name: "John Smith",
        phoneNumber: "07812423432"
    ))
}
