public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingFileMemberRemoveActionResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.SharingFileMemberRemoveActionResultSuccess)
        indirect case memberError(Dropbox.SharingFileMemberRemoveActionResultMemberError)
        case other(JSON)
    }
}

extension Dropbox.SharingFileMemberRemoveActionResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("member_error") { return .memberError(try Dropbox.SharingFileMemberRemoveActionResultMemberError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.SharingFileMemberRemoveActionResultSuccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.SharingFileMemberRemoveActionResultSuccess.coder.json(value)
                case .memberError(let value): try Dropbox.SharingFileMemberRemoveActionResultMemberError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
