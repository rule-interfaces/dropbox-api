public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderSpaceLimitCapsTypeRequest: Hashable, Sendable, JSON.Coded {
        indirect case off(Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff)
        indirect case soft(Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft)
        indirect case hard(Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("soft") { return .soft(try Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("hard") { return .hard(try Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff.coder.json(value)
                case .soft(let value): try Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft.coder.json(value)
                case .hard(let value): try Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
