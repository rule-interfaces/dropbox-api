public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingVisibility: Hashable, Sendable, JSON.Coded {
        indirect case `public`(Dropbox.SharingVisibilityPublic)
        indirect case teamOnly(Dropbox.SharingVisibilityTeamOnly)
        indirect case password(Dropbox.SharingVisibilityPassword)
        indirect case teamAndPassword(Dropbox.SharingVisibilityTeamAndPassword)
        indirect case sharedFolderOnly(Dropbox.SharingVisibilitySharedFolderOnly)
        case other(JSON)
    }
}

extension Dropbox.SharingVisibility {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.SharingVisibilityPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.SharingVisibilityTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.SharingVisibilityPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_password") { return .teamAndPassword(try Dropbox.SharingVisibilityTeamAndPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_folder_only") { return .sharedFolderOnly(try Dropbox.SharingVisibilitySharedFolderOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`public`(let value): try Dropbox.SharingVisibilityPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.SharingVisibilityTeamOnly.coder.json(value)
                case .password(let value): try Dropbox.SharingVisibilityPassword.coder.json(value)
                case .teamAndPassword(let value): try Dropbox.SharingVisibilityTeamAndPassword.coder.json(value)
                case .sharedFolderOnly(let value): try Dropbox.SharingVisibilitySharedFolderOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
