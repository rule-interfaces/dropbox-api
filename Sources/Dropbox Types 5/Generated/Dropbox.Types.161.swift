public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamHasTeamSharedDropboxValue: Hashable, Sendable, JSON.Coded {
        indirect case hasTeamSharedDropbox(Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox)
        case other(JSON)
    }
}

extension Dropbox.TeamHasTeamSharedDropboxValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("has_team_shared_dropbox") {
                    return .hasTeamSharedDropbox(try Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hasTeamSharedDropbox(let value): try Dropbox.TeamHasTeamSharedDropboxValueHasTeamSharedDropbox.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
