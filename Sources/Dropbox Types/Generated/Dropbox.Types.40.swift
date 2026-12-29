public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum SharingJobError: Hashable, Sendable, JSON.Coded {
        indirect case unshareFolderError(Dropbox.SharingJobErrorUnshareFolderError)
        indirect case removeFolderMemberError(Dropbox.SharingJobErrorRemoveFolderMemberError)
        indirect case relinquishFolderMembershipError(Dropbox.SharingJobErrorRelinquishFolderMembershipError)
        case other(JSON)
    }
}

extension Dropbox.SharingJobError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("unshare_folder_error") { return .unshareFolderError(try Dropbox.SharingJobErrorUnshareFolderError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove_folder_member_error") {
                    return .removeFolderMemberError(try Dropbox.SharingJobErrorRemoveFolderMemberError.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("relinquish_folder_membership_error") {
                    return .relinquishFolderMembershipError(try Dropbox.SharingJobErrorRelinquishFolderMembershipError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unshareFolderError(let value): try Dropbox.SharingJobErrorUnshareFolderError.coder.json(value)
                case .removeFolderMemberError(let value): try Dropbox.SharingJobErrorRemoveFolderMemberError.coder.json(value)
                case .relinquishFolderMembershipError(let value): try Dropbox.SharingJobErrorRelinquishFolderMembershipError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
