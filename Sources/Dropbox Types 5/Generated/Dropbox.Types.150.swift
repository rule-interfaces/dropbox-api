public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkAction: Hashable, Sendable, JSON.Coded {
        indirect case changeAccessLevel(Dropbox.SharingLinkActionChangeAccessLevel)
        indirect case changeAudience(Dropbox.SharingLinkActionChangeAudience)
        indirect case removeExpiry(Dropbox.SharingLinkActionRemoveExpiry)
        indirect case removePassword(Dropbox.SharingLinkActionRemovePassword)
        indirect case setExpiry(Dropbox.SharingLinkActionSetExpiry)
        indirect case setPassword(Dropbox.SharingLinkActionSetPassword)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkAction {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("change_access_level") { return .changeAccessLevel(try Dropbox.SharingLinkActionChangeAccessLevel.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("change_audience") { return .changeAudience(try Dropbox.SharingLinkActionChangeAudience.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_expiry") { return .removeExpiry(try Dropbox.SharingLinkActionRemoveExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_password") { return .removePassword(try Dropbox.SharingLinkActionRemovePassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("set_expiry") { return .setExpiry(try Dropbox.SharingLinkActionSetExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("set_password") { return .setPassword(try Dropbox.SharingLinkActionSetPassword.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .changeAccessLevel(let value): try Dropbox.SharingLinkActionChangeAccessLevel.coder.json(value)
                case .changeAudience(let value): try Dropbox.SharingLinkActionChangeAudience.coder.json(value)
                case .removeExpiry(let value): try Dropbox.SharingLinkActionRemoveExpiry.coder.json(value)
                case .removePassword(let value): try Dropbox.SharingLinkActionRemovePassword.coder.json(value)
                case .setExpiry(let value): try Dropbox.SharingLinkActionSetExpiry.coder.json(value)
                case .setPassword(let value): try Dropbox.SharingLinkActionSetPassword.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
