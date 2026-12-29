public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum UsersTeamSharedDropboxValue: Hashable, Sendable, JSON.Coded {
        indirect case enabled(Dropbox.UsersTeamSharedDropboxValueEnabled)
        case other(JSON)
    }
}

extension Dropbox.UsersTeamSharedDropboxValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.UsersTeamSharedDropboxValueEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enabled(let value): try Dropbox.UsersTeamSharedDropboxValueEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
