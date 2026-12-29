public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharedFolderAccessError: Hashable, Sendable, JSON.Coded {
        indirect case invalidId(Dropbox.SharingSharedFolderAccessErrorInvalidId)
        indirect case notAMember(Dropbox.SharingSharedFolderAccessErrorNotAMember)
        indirect case invalidMember(Dropbox.SharingSharedFolderAccessErrorInvalidMember)
        indirect case emailUnverified(Dropbox.SharingSharedFolderAccessErrorEmailUnverified)
        indirect case unmounted(Dropbox.SharingSharedFolderAccessErrorUnmounted)
        case other(JSON)
    }
}

extension Dropbox.SharingSharedFolderAccessError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("invalid_id") { return .invalidId(try Dropbox.SharingSharedFolderAccessErrorInvalidId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_a_member") { return .notAMember(try Dropbox.SharingSharedFolderAccessErrorNotAMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_member") { return .invalidMember(try Dropbox.SharingSharedFolderAccessErrorInvalidMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email_unverified") { return .emailUnverified(try Dropbox.SharingSharedFolderAccessErrorEmailUnverified.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unmounted") { return .unmounted(try Dropbox.SharingSharedFolderAccessErrorUnmounted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invalidId(let value): try Dropbox.SharingSharedFolderAccessErrorInvalidId.coder.json(value)
                case .notAMember(let value): try Dropbox.SharingSharedFolderAccessErrorNotAMember.coder.json(value)
                case .invalidMember(let value): try Dropbox.SharingSharedFolderAccessErrorInvalidMember.coder.json(value)
                case .emailUnverified(let value): try Dropbox.SharingSharedFolderAccessErrorEmailUnverified.coder.json(value)
                case .unmounted(let value): try Dropbox.SharingSharedFolderAccessErrorUnmounted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
