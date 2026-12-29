public import Dropbox_Contracts_1
public import Dropbox_Contracts_2
public import Dropbox_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DropboxContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var account: DropboxContracts1.Account { get }
            var auth: DropboxContracts1.Auth { get }
            var check: DropboxContracts1.Check { get }
            var contacts: DropboxContracts1.Contacts { get }
            var fileProperties: DropboxContracts1.FileProperties { get }
            var fileRequests: DropboxContracts1.FileRequests { get }
            var files: DropboxContracts1.Files { get }
            var openid: DropboxContracts1.Openid { get }
            var paper: DropboxContracts1.Paper { get }
            var sharing: DropboxContracts2.Sharing { get }
            var team: DropboxContracts2.Team { get }
            var teamLog: DropboxContracts3.TeamLog { get }
            var users: DropboxContracts3.Users { get }
        }
    }
}

extension DropboxContracts.API: HTTP.Interface {}

extension DropboxContracts.API {
    public typealias Account = DropboxContracts1.Account
}

extension DropboxContracts.API {
    public typealias Auth = DropboxContracts1.Auth
}

extension DropboxContracts.API {
    public typealias Check = DropboxContracts1.Check
}

extension DropboxContracts.API {
    public typealias Contacts = DropboxContracts1.Contacts
}

extension DropboxContracts.API {
    public typealias FileProperties = DropboxContracts1.FileProperties
}

extension DropboxContracts.API {
    public typealias FileRequests = DropboxContracts1.FileRequests
}

extension DropboxContracts.API {
    public typealias Files = DropboxContracts1.Files
}

extension DropboxContracts.API {
    public typealias Openid = DropboxContracts1.Openid
}

extension DropboxContracts.API {
    public typealias Paper = DropboxContracts1.Paper
}

extension DropboxContracts.API {
    public typealias Sharing = DropboxContracts2.Sharing
}

extension DropboxContracts.API {
    public typealias Team = DropboxContracts2.Team
}

extension DropboxContracts.API {
    public typealias TeamLog = DropboxContracts3.TeamLog
}

extension DropboxContracts.API {
    public typealias Users = DropboxContracts3.Users
}
