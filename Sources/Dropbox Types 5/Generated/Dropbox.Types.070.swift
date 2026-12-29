public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingRequestedVisibility: Hashable, Sendable, JSON.Coded {
        indirect case `public`(Dropbox.SharingRequestedVisibilityPublic)
        indirect case teamOnly(Dropbox.SharingRequestedVisibilityTeamOnly)
        indirect case password(Dropbox.SharingRequestedVisibilityPassword)
        case other(JSON)
    }
}

extension Dropbox.SharingRequestedVisibility {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.SharingRequestedVisibilityPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.SharingRequestedVisibilityTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.SharingRequestedVisibilityPassword.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`public`(let value): try Dropbox.SharingRequestedVisibilityPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.SharingRequestedVisibilityTeamOnly.coder.json(value)
                case .password(let value): try Dropbox.SharingRequestedVisibilityPassword.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
