public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSharedLinkDefaultPermissionsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault)
        indirect case edit(Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit)
        indirect case view(Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("edit") { return .edit(try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("view") { return .view(try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault.coder.json(value)
                case .edit(let value): try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit.coder.json(value)
                case .view(let value): try Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
