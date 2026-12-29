public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharedLinkDefaultPermissionsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyDefault)
        indirect case edit(Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit)
        indirect case view(Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("edit") { return .edit(try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("view") { return .view(try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyDefault.coder.json(value)
                case .edit(let value): try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit.coder.json(value)
                case .view(let value): try Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
