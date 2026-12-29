public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharedLinkAccessFailureReason: Hashable, Sendable, JSON.Coded {
        indirect case loginRequired(Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired)
        indirect case emailVerifyRequired(Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired)
        indirect case passwordRequired(Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired)
        indirect case teamOnly(Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly)
        indirect case ownerOnly(Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly)
        case other(JSON)
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReason {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("login_required") { return .loginRequired(try Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email_verify_required") {
                    return .emailVerifyRequired(try Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("password_required") { return .passwordRequired(try Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("owner_only") { return .ownerOnly(try Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .loginRequired(let value): try Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired.coder.json(value)
                case .emailVerifyRequired(let value): try Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired.coder.json(value)
                case .passwordRequired(let value): try Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired.coder.json(value)
                case .teamOnly(let value): try Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly.coder.json(value)
                case .ownerOnly(let value): try Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
