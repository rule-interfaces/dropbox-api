public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamFolderSpaceCapsType: Hashable, Sendable, JSON.Coded {
        indirect case hard(Dropbox.TeamLogTeamFolderSpaceCapsTypeHard)
        indirect case off(Dropbox.TeamLogTeamFolderSpaceCapsTypeOff)
        indirect case soft(Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("hard") { return .hard(try Dropbox.TeamLogTeamFolderSpaceCapsTypeHard.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamLogTeamFolderSpaceCapsTypeOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("soft") { return .soft(try Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hard(let value): try Dropbox.TeamLogTeamFolderSpaceCapsTypeHard.coder.json(value)
                case .off(let value): try Dropbox.TeamLogTeamFolderSpaceCapsTypeOff.coder.json(value)
                case .soft(let value): try Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
