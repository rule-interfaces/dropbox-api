public import Dropbox_Types_1
public import IETF_RFC_9110

extension Dropbox {
    @frozen public enum Member: Hashable, Sendable {
        case user(String)
        case admin(String)
    }
}

extension Dropbox.Member {
    public var name: IETF.RFC.`9110`.Field.Name {
        switch self {
        case .user: .init(unchecked: "Dropbox-API-Select-User")
        case .admin: .init(unchecked: "Dropbox-API-Select-Admin")
        }
    }

    public var id: String {
        switch self {
        case .user(let id), .admin(let id): id
        }
    }
}
