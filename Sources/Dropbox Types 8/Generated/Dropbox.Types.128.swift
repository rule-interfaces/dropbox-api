public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingFileMemberActionError: Hashable, Sendable, JSON.Coded {
        indirect case invalidMember(Dropbox.SharingFileMemberActionErrorInvalidMember)
        indirect case noPermission(Dropbox.SharingFileMemberActionErrorNoPermission)
        indirect case accessError(Dropbox.SharingFileMemberActionErrorAccessError)
        indirect case noExplicitAccess(Dropbox.SharingFileMemberActionErrorNoExplicitAccess)
        case other(JSON)
    }
}

extension Dropbox.SharingFileMemberActionError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingFileMemberActionErrorAccessError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_member") { return .invalidMember(try Dropbox.SharingFileMemberActionErrorInvalidMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingFileMemberActionErrorNoPermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_explicit_access") { return .noExplicitAccess(try Dropbox.SharingFileMemberActionErrorNoExplicitAccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invalidMember(let value): try Dropbox.SharingFileMemberActionErrorInvalidMember.coder.json(value)
                case .noPermission(let value): try Dropbox.SharingFileMemberActionErrorNoPermission.coder.json(value)
                case .accessError(let value): try Dropbox.SharingFileMemberActionErrorAccessError.coder.json(value)
                case .noExplicitAccess(let value): try Dropbox.SharingFileMemberActionErrorNoExplicitAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
