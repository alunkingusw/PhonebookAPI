//
//  ContactView.swift
//  Phonebook
//
//  Created by Alun King on 07/02/2025.
//

import SwiftUI

struct ContactView: View {
    @ObservedObject var contact:Contact
    @State var isEditPresented:Bool = false
    
    @ObservedObject var phonebookManager:PhonebookManager
    //create a temp contact for the editing screen
    @StateObject var tempContact:Contact = Contact(name:"", phoneNumber:"")
    var body: some View {
        NavigationView{
            VStack{
                Text(contact.name).font(.title)
                VStack(alignment: .leading, spacing:20){
                    VStack(alignment: .leading){
                        Text("Phone").font(.headline)
                        Text(contact.phoneNumber)
                    }
                    VStack(alignment: .leading){
                        Text("Email").font(.headline)
                        Text(contact.email)
                    }
                    VStack(alignment: .leading){
                        Text("Address").font(.headline)
                        Text(contact.addressLine1)
                        Text(contact.addressLine2)
                        Text(contact.addressLine3)
                        Text(contact.postcode)
                    }
                    VStack{}.frame(maxWidth:.infinity)
                }.padding()
                Spacer()
            }.toolbar{
                ToolbarItem(placement:.topBarTrailing){
                    Button{
                        isEditPresented = true
                        //copy over the details here, but this code could
                        //be written in the model as a function
                        tempContact.name = contact.name
                        tempContact.phoneNumber = contact.phoneNumber
                        tempContact.email = contact.email
                        tempContact.addressLine1 = contact.addressLine1
                        tempContact.addressLine2 = contact.addressLine2
                        tempContact.addressLine3 = contact.addressLine3
                        tempContact.postcode = contact.postcode
                    }label:{
                        Text("Edit")
                    }
                }
            }.sheet(isPresented: $isEditPresented, content: {
                NavigationView{
                    AddContactView(contact:tempContact)
                        .toolbar{
                            ToolbarItem(placement:.topBarLeading){
                                Button{
                                    isEditPresented = false
                                }label:{
                                    Text("Cancel")
                                }
                            }
                            ToolbarItem(placement:.topBarTrailing){
                                Button{
                                    isEditPresented = false
                                    //now copy the details from the temp contact
                                    //do this via the phonebookManager
                                    //so the edit is called in the model.
                                    phonebookManager.update(contact:tempContact, withId: contact.id)
                                }label:{
                                    Text("Save")
                                }
                            }
                        }
                }
            })
            
            
        }//end of navigationView
    }
}

#Preview {
    ContactView(contact:Contact(
        name: "John Smith",
        phoneNumber: "07812423432",
        email: "john.smith@email.com",
        addressLine1: "31 Normal Road",
        addressLine2: "Average Area",
        addressLine3: "Typical Town",
        postcode: "AV34 4GE"
    ), phonebookManager:PhonebookManager())
}
