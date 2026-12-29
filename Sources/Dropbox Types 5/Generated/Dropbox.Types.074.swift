public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkExpiry: Hashable, Sendable, JSON.Coded {
        indirect case removeExpiry(Dropbox.SharingLinkExpiryRemoveExpiry)
        indirect case setExpiry(Dropbox.SharingLinkExpirySetExpiry)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkExpiry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("set_expiry") { return .setExpiry(try Dropbox.SharingLinkExpirySetExpiry.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_expiry") { return .removeExpiry(try Dropbox.SharingLinkExpiryRemoveExpiry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .removeExpiry(let value): try Dropbox.SharingLinkExpiryRemoveExpiry.coder.json(value)
                case .setExpiry(let value): try Dropbox.SharingLinkExpirySetExpiry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
