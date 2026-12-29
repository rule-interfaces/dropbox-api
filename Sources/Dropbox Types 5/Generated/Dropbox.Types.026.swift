public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamGroupSelector: Hashable, Sendable, JSON.Coded {
        indirect case groupId(Dropbox.TeamGroupSelectorGroupId)
        indirect case groupExternalId(Dropbox.TeamGroupSelectorGroupExternalId)
        case other(JSON)
    }
}

extension Dropbox.TeamGroupSelector {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("group_id") { return .groupId(try Dropbox.TeamGroupSelectorGroupId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_external_id") { return .groupExternalId(try Dropbox.TeamGroupSelectorGroupExternalId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .groupId(let value): try Dropbox.TeamGroupSelectorGroupId.coder.json(value)
                case .groupExternalId(let value): try Dropbox.TeamGroupSelectorGroupExternalId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
