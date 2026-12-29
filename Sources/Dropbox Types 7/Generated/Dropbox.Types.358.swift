public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSpaceCapsType: Hashable, Sendable, JSON.Coded {
        indirect case hard(Dropbox.TeamLogSpaceCapsTypeHard)
        indirect case off(Dropbox.TeamLogSpaceCapsTypeOff)
        indirect case soft(Dropbox.TeamLogSpaceCapsTypeSoft)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSpaceCapsType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("hard") { return .hard(try Dropbox.TeamLogSpaceCapsTypeHard.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamLogSpaceCapsTypeOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("soft") { return .soft(try Dropbox.TeamLogSpaceCapsTypeSoft.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hard(let value): try Dropbox.TeamLogSpaceCapsTypeHard.coder.json(value)
                case .off(let value): try Dropbox.TeamLogSpaceCapsTypeOff.coder.json(value)
                case .soft(let value): try Dropbox.TeamLogSpaceCapsTypeSoft.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
