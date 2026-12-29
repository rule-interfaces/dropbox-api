public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingChangeLinkExpirationPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allowed(Dropbox.SharingChangeLinkExpirationPolicyAllowed)
        indirect case notAllowed(Dropbox.SharingChangeLinkExpirationPolicyNotAllowed)
        case other(JSON)
    }
}

extension Dropbox.SharingChangeLinkExpirationPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allowed") { return .allowed(try Dropbox.SharingChangeLinkExpirationPolicyAllowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_allowed") { return .notAllowed(try Dropbox.SharingChangeLinkExpirationPolicyNotAllowed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allowed(let value): try Dropbox.SharingChangeLinkExpirationPolicyAllowed.coder.json(value)
                case .notAllowed(let value): try Dropbox.SharingChangeLinkExpirationPolicyNotAllowed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
