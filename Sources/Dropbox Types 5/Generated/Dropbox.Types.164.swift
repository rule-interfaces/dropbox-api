public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamHasDistinctMemberHomesValue: Hashable, Sendable, JSON.Coded {
        indirect case hasDistinctMemberHomes(Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes)
        case other(JSON)
    }
}

extension Dropbox.TeamHasDistinctMemberHomesValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("has_distinct_member_homes") {
                    return .hasDistinctMemberHomes(try Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hasDistinctMemberHomes(let value): try Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
