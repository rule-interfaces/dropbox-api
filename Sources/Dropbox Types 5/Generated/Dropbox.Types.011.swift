public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingMemberSelectorRequest: Hashable, Sendable, JSON.Coded {
        indirect case dropboxId(Dropbox.SharingMemberSelectorDropboxId)
        indirect case email(Dropbox.SharingMemberSelectorEmail)
        case other(JSON)
    }
}

extension Dropbox.SharingMemberSelectorRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("dropbox_id") { return .dropboxId(try Dropbox.SharingMemberSelectorDropboxId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email") { return .email(try Dropbox.SharingMemberSelectorEmail.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dropboxId(let value): try Dropbox.SharingMemberSelectorDropboxId.coder.json(value)
                case .email(let value): try Dropbox.SharingMemberSelectorEmail.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
