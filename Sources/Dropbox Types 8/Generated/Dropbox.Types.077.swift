public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingListFileMembersIndividualResult: Hashable, Sendable, JSON.Coded {
        indirect case result(Dropbox.SharingListFileMembersIndividualResultResult)
        indirect case accessError(Dropbox.SharingListFileMembersIndividualResultAccessError)
        case other(JSON)
    }
}

extension Dropbox.SharingListFileMembersIndividualResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("result") { return .result(try Dropbox.SharingListFileMembersIndividualResultResult.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingListFileMembersIndividualResultAccessError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .result(let value): try Dropbox.SharingListFileMembersIndividualResultResult.coder.json(value)
                case .accessError(let value): try Dropbox.SharingListFileMembersIndividualResultAccessError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
