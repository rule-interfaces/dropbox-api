public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamGroupsSelector: Hashable, Sendable, JSON.Coded {
        indirect case groupIds(Dropbox.TeamGroupsSelectorGroupIds)
        indirect case groupExternalIds(Dropbox.TeamGroupsSelectorGroupExternalIds)
        case other(JSON)
    }
}

extension Dropbox.TeamGroupsSelector {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("group_ids") { return .groupIds(try Dropbox.TeamGroupsSelectorGroupIds.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_external_ids") { return .groupExternalIds(try Dropbox.TeamGroupsSelectorGroupExternalIds.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .groupIds(let value): try Dropbox.TeamGroupsSelectorGroupIds.coder.json(value)
                case .groupExternalIds(let value): try Dropbox.TeamGroupsSelectorGroupExternalIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
