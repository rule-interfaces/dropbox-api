public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharedLinkAccessLevel: Hashable, Sendable, JSON.Coded {
        indirect case none(Dropbox.TeamLogSharedLinkAccessLevelNone)
        indirect case reader(Dropbox.TeamLogSharedLinkAccessLevelReader)
        indirect case writer(Dropbox.TeamLogSharedLinkAccessLevelWriter)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharedLinkAccessLevel {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("none") { return .none(try Dropbox.TeamLogSharedLinkAccessLevelNone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reader") { return .reader(try Dropbox.TeamLogSharedLinkAccessLevelReader.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("writer") { return .writer(try Dropbox.TeamLogSharedLinkAccessLevelWriter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .none(let value): try Dropbox.TeamLogSharedLinkAccessLevelNone.coder.json(value)
                case .reader(let value): try Dropbox.TeamLogSharedLinkAccessLevelReader.coder.json(value)
                case .writer(let value): try Dropbox.TeamLogSharedLinkAccessLevelWriter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
