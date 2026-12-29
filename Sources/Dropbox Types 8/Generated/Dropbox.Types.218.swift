public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharedFolderMemberError: Hashable, Sendable, JSON.Coded {
        indirect case invalidDropboxId(Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId)
        indirect case notAMember(Dropbox.SharingSharedFolderMemberErrorNotAMember)
        indirect case noExplicitAccess(Dropbox.SharingSharedFolderMemberErrorNoExplicitAccess)
        case other(JSON)
    }
}

extension Dropbox.SharingSharedFolderMemberError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("invalid_dropbox_id") { return .invalidDropboxId(try Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_a_member") { return .notAMember(try Dropbox.SharingSharedFolderMemberErrorNotAMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_explicit_access") { return .noExplicitAccess(try Dropbox.SharingSharedFolderMemberErrorNoExplicitAccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invalidDropboxId(let value): try Dropbox.SharingSharedFolderMemberErrorInvalidDropboxId.coder.json(value)
                case .notAMember(let value): try Dropbox.SharingSharedFolderMemberErrorNotAMember.coder.json(value)
                case .noExplicitAccess(let value): try Dropbox.SharingSharedFolderMemberErrorNoExplicitAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
