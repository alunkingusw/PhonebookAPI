//  ContentView.swift
import SwiftUI
 
struct ContentView: View {
    @ObservedObject var phonebookManager:PhonebookManager
    @StateObject var newContact = Contact(name: "", phoneNumber: "")

    @State private var isPresented:Bool = false
    
    var body: some View {
        NavigationView{
            List(phonebookManager.contacts) { contact in
                //pass the contact name to be rendered in the view
                NavigationLink(destination: ContactView(contact: contact, phonebookManager: phonebookManager)){
                    ContactListView(contact:contact)
                    
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    //the button is hidden in the swipe menu
                    //we set is as destructive so it is rendered according to the theme as a delete button
                    //in this instance this means it is coloured red.
                    Button(role: .destructive) {
                        //this action is called when the user either swipes or taps on the button
                        phonebookManager.remove(contact: contact)
                    } label: {
                        //this describes the text and icon on the button
                        Label("Delete", systemImage: "trash")
                    }
                }
            }.navigationTitle("Contacts").sheet(isPresented: $isPresented, content:{
                NavigationView{
                    VStack{
                        AddContactView(contact:newContact)
                    }
                    .toolbar{
                        ToolbarItem(placement:.confirmationAction){
                            Button("Save"){
                                isPresented = false
                                print("save")
                                isPresented = false
                                phonebookManager.add(contact:Contact(
                                    name:newContact.name,
                                    phoneNumber: newContact.phoneNumber,
                                    email:newContact.email,
                                    addressLine1: newContact.addressLine1,
                                    addressLine2:newContact.addressLine2,
                                    addressLine3:newContact.addressLine3,
                                    postcode:newContact.postcode
                                ))
                                newContact.name = ""
                                newContact.phoneNumber = ""
                                newContact.email = ""
                                newContact.addressLine1 = ""
                                newContact.addressLine2 = ""
                                newContact.addressLine3 = ""
                                newContact.postcode = ""
                                
                            }
                        }
                        ToolbarItem(placement:.cancellationAction){
                            Button("Cancel"){
                                isPresented = false
                            }
                        }
                    }
                    
                }
            }
            )
            .toolbar{
                ToolbarItem(placement:.topBarTrailing){
                    Button{
                        isPresented = true
                    }label:{
                        Image(systemName:"plus")
                    }
                }
            }
        }
    }
}
 
#Preview {
    ContentView(phonebookManager:PhonebookManager())
}
