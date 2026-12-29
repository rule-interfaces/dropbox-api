public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExternalSharingSetting: Hashable, Sendable, JSON.Coded {
        indirect case allow(Dropbox.TeamLogExternalSharingSettingAllow)
        indirect case forbid(Dropbox.TeamLogExternalSharingSettingForbid)
        indirect case unset(Dropbox.TeamLogExternalSharingSettingUnset)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExternalSharingSetting {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allow") { return .allow(try Dropbox.TeamLogExternalSharingSettingAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("forbid") { return .forbid(try Dropbox.TeamLogExternalSharingSettingForbid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unset") { return .unset(try Dropbox.TeamLogExternalSharingSettingUnset.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Dropbox.TeamLogExternalSharingSettingAllow.coder.json(value)
                case .forbid(let value): try Dropbox.TeamLogExternalSharingSettingForbid.coder.json(value)
                case .unset(let value): try Dropbox.TeamLogExternalSharingSettingUnset.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
