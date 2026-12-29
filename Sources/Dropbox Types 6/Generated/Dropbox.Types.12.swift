public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMediaHubProjectRole: Hashable, Sendable, JSON.Coded {
        indirect case editor(Dropbox.TeamLogMediaHubProjectRoleEditor)
        indirect case owner(Dropbox.TeamLogMediaHubProjectRoleOwner)
        indirect case reviewer(Dropbox.TeamLogMediaHubProjectRoleReviewer)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMediaHubProjectRole {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("editor") { return .editor(try Dropbox.TeamLogMediaHubProjectRoleEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("owner") { return .owner(try Dropbox.TeamLogMediaHubProjectRoleOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reviewer") { return .reviewer(try Dropbox.TeamLogMediaHubProjectRoleReviewer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .editor(let value): try Dropbox.TeamLogMediaHubProjectRoleEditor.coder.json(value)
                case .owner(let value): try Dropbox.TeamLogMediaHubProjectRoleOwner.coder.json(value)
                case .reviewer(let value): try Dropbox.TeamLogMediaHubProjectRoleReviewer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
