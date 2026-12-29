public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamHasTeamSelectiveSyncValue: Hashable, Sendable, JSON.Coded {
        indirect case hasTeamSelectiveSync(Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync)
        case other(JSON)
    }
}

extension Dropbox.TeamHasTeamSelectiveSyncValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("has_team_selective_sync") {
                    return .hasTeamSelectiveSync(try Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hasTeamSelectiveSync(let value): try Dropbox.TeamHasTeamSelectiveSyncValueHasTeamSelectiveSync.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
