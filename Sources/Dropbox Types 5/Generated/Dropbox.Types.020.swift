public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingAclUpdatePolicyRequest: Hashable, Sendable, JSON.Coded {
        indirect case owner(Dropbox.SharingAclUpdatePolicyOwner)
        indirect case editors(Dropbox.SharingAclUpdatePolicyEditors)
        case other(JSON)
    }
}

extension Dropbox.SharingAclUpdatePolicyRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("owner") { return .owner(try Dropbox.SharingAclUpdatePolicyOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editors") { return .editors(try Dropbox.SharingAclUpdatePolicyEditors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .owner(let value): try Dropbox.SharingAclUpdatePolicyOwner.coder.json(value)
                case .editors(let value): try Dropbox.SharingAclUpdatePolicyEditors.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
