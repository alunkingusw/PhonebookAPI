//  AddContactView.swift
//  PhonebookTutorial
 
import SwiftUI
 
struct AddContactView: View {
    //set up the variables that are in the textfields
    @ObservedObject var contact:Contact
        //note, we have deleted all the @State variables and replaced it with the @ObservedObject

    
    
    var body: some View {
        NavigationView{
            Form{
                TextField("Name", text:$contact.name)
                TextField("Phone Number", text:$contact.phoneNumber)
                TextField("Email", text:$contact.email)
                TextField("House no/name", text:$contact.addressLine1)
                TextField("Street", text:$contact.addressLine2)
                TextField("Town/city", text:$contact.addressLine3)
                TextField("Postcode", text:$contact.postcode)
                
            }
        }
    }
}
 
#Preview {
    AddContactView(contact:Contact(name:"Example Contact", phoneNumber: "0987654321"))
}
 
