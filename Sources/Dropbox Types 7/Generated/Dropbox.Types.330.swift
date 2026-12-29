public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderTeamSharedDropboxError: Hashable, Sendable, JSON.Coded {
        indirect case disallowed(Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderTeamSharedDropboxError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disallowed") { return .disallowed(try Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disallowed(let value): try Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
