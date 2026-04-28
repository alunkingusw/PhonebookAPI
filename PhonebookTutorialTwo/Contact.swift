//Contact.Swift
import SwiftUI
import SwiftData
 
/*
 * We define our contact data type here
 * with the relevant fields to store some contact details.
 * the Identifiable implementation means each contact has a unique ID
 */
class Contact:Identifiable, ObservableObject, Decodable{
    var id = UUID() // we create a unique ID for each contact that is constructed
    @Published var name:String
    @Published var phoneNumber:String
    @Published var email:String
    @Published var addressLine1:String
    @Published var addressLine2:String
    @Published var addressLine3:String
    @Published var postcode:String
    
    /*
     * Here is our custom initializer.
     * We have made it to override the default constructor
     * Ours provides default values for most of the fields, so the user
     * doesn't have to provide all of them on initialisation.
     */
    init(name: String,
         phoneNumber: String,
         email: String="",
         addressLine1: String="",
         addressLine2: String="",
         addressLine3: String="",
         postcode: String="") {
        self.name = name
        self.phoneNumber = phoneNumber
        self.email = email
        self.addressLine1 = addressLine1
        self.addressLine2 = addressLine2
        self.addressLine3 = addressLine3
        self.postcode = postcode
    }
    
    /* The structs here are written to decode from JSON.
     * Each item in the coding key matches a field we need from the returned API call.
     * Note also, because the address is a subset in the JSON, we have a separate struct for it.
     */
    struct JSONUser:Decodable{
        let firstName:String
        let lastName:String
        let email:String
        let phone:String
        let address:AddressFields
    }
    struct AddressFields:Decodable{
        let address:String
        let city:String
        let state:String
        let postalCode:String
    }
    /*this function is used to create a contact from a JSON call*/
    required init(from decoder:Decoder) throws{
        let jsonUser = try JSONUser(from: decoder)
        
        name = String(jsonUser.firstName + " " + jsonUser.lastName)
        phoneNumber = jsonUser.phone
        email = jsonUser.email
        addressLine1 = jsonUser.address.address
        addressLine2 = jsonUser.address.city
        addressLine3 = jsonUser.address.state
        postcode = jsonUser.address.postalCode
    }
}
