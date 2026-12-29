public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingFileMemberActionIndividualResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.SharingFileMemberActionIndividualResultSuccess)
        indirect case memberError(Dropbox.SharingFileMemberActionIndividualResultMemberError)
        case other(JSON)
    }
}

extension Dropbox.SharingFileMemberActionIndividualResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("member_error") { return .memberError(try Dropbox.SharingFileMemberActionIndividualResultMemberError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.SharingFileMemberActionIndividualResultSuccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.SharingFileMemberActionIndividualResultSuccess.coder.json(value)
                case .memberError(let value): try Dropbox.SharingFileMemberActionIndividualResultMemberError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
