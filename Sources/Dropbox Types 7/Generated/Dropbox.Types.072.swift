public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamRevokeLinkedAppError: Hashable, Sendable, JSON.Coded {
        indirect case appNotFound(Dropbox.TeamRevokeLinkedAppErrorAppNotFound)
        indirect case memberNotFound(Dropbox.TeamRevokeLinkedAppErrorMemberNotFound)
        indirect case appFolderRemovalNotSupported(Dropbox.TeamRevokeLinkedAppErrorAppFolderRemovalNotSupported)
        case other(JSON)
    }
}

extension Dropbox.TeamRevokeLinkedAppError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("app_not_found") { return .appNotFound(try Dropbox.TeamRevokeLinkedAppErrorAppNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_not_found") { return .memberNotFound(try Dropbox.TeamRevokeLinkedAppErrorMemberNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app_folder_removal_not_supported") {
                    return .appFolderRemovalNotSupported(try Dropbox.TeamRevokeLinkedAppErrorAppFolderRemovalNotSupported.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appNotFound(let value): try Dropbox.TeamRevokeLinkedAppErrorAppNotFound.coder.json(value)
                case .memberNotFound(let value): try Dropbox.TeamRevokeLinkedAppErrorMemberNotFound.coder.json(value)
                case .appFolderRemovalNotSupported(let value): try Dropbox.TeamRevokeLinkedAppErrorAppFolderRemovalNotSupported.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
