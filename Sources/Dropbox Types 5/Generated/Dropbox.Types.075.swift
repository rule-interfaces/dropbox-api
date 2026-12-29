public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkPassword: Hashable, Sendable, JSON.Coded {
        indirect case removePassword(Dropbox.SharingLinkPasswordRemovePassword)
        indirect case setPassword(Dropbox.SharingLinkPasswordSetPassword)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkPassword {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("set_password") { return .setPassword(try Dropbox.SharingLinkPasswordSetPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_password") { return .removePassword(try Dropbox.SharingLinkPasswordRemovePassword.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .removePassword(let value): try Dropbox.SharingLinkPasswordRemovePassword.coder.json(value)
                case .setPassword(let value): try Dropbox.SharingLinkPasswordSetPassword.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
