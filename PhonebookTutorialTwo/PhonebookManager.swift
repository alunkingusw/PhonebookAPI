


// PhonebookManagerswift
import Foundation

class PhonebookManager: ObservableObject{
    
    @Published var contacts: [Contact] = [] //Use this to keep all the contacts
    
    @MainActor
    init(contacts: [Contact] = []) {
        self.contacts = contacts
        //connect to the API here and get the authentication token
        Task {
            do{
                let accessToken = try await authenticateUser()
                let fetchedContacts = try await getContacts()
                //once we have the access token, we can request the list of users to display
                self.contacts.append(contentsOf: fetchedContacts)
                
            } catch {
                print("Error fetching contacts: \(error.localizedDescription)")
            }
        }
        //then we query the API for the list of contacts
        
    }
    
    // Function to add a new contact
    func add(contact:Contact) {
        contacts.append(contact)
    }
    
    // Function to remove a contact by reference
    func remove(contact: Contact) {
        //find the first contact that matches the ID
        //as they are identifiable, there should only be one.
        if let index = contacts.firstIndex(where: { $0.id == contact.id }) {
            contacts.remove(at: index)
        }
    }
    
    //Function to remove contact by ID, incase we don't have the full contact
    func removeContact(id: UUID){
        contacts.removeAll(where: {$0.id == id})
    }
    
    // Function to update a contact.
    //We take the new details and the existing ID
    func update(contact: Contact, withId:UUID){
        if let index = contacts.firstIndex(where: {$0.id == withId}){
            //we copy the fields over carefully so we don't overwrite the ID.
            contacts[index].name = contact.name
            contacts[index].phoneNumber = contact.phoneNumber
            contacts[index].email = contact.email
            contacts[index].addressLine1 = contact.addressLine1
            contacts[index].addressLine2 = contact.addressLine2
            contacts[index].addressLine3 = contact.addressLine3
            contacts[index].postcode = contact.postcode
        }
    }
    
    /*
     Create a call that can throw an error, where we authenticate the user from dummyjson.com
     */
    func authenticateUser() async throws -> String {
        //this struct lets us decode our JSON response easily.
        //The fields must match the expected fields in the JSON response
        struct LoginResponse: Decodable {
            let accessToken: String
        }
        let url = URL(string: "https://dummyjson.com/user/login")!
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"

        let parameters: [String: String] = [
            "username": "emilys",
            "password": "emilyspass"
        ]
        
        do {
            request.httpBody = try JSONEncoder().encode(parameters)
        } catch {
            throw error
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            
            let decodedResponse = try JSONDecoder().decode(LoginResponse.self, from: data)

            return decodedResponse.accessToken
        } catch {
            throw error
        }
    }
    
    func getContacts() async throws -> [Contact] {
        //make a struct that aligns with the expected response
        struct UsersResponse:Decodable{
            let users:[Contact]
        }
        
        //build our request. We could use the access token here
        let url = URL(string: "https://dummyjson.com/users")!
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        //Example of how to add the access token to the Authorization header
        //let accessToken = "example_access_token_here"
        //request.setValue("\(accessToken)", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            
            //use the struct above to look for the 'users' and decode it from JSON
            let decodedResponse = try JSONDecoder().decode(UsersResponse.self, from: data)

            return decodedResponse.users
        } catch {
            throw error
        }
    }
}
