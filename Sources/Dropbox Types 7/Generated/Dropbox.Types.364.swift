public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesPaperDeploymentPolicy: Hashable, Sendable, JSON.Coded {
        indirect case full(Dropbox.TeamPoliciesPaperDeploymentPolicyFull)
        indirect case partial(Dropbox.TeamPoliciesPaperDeploymentPolicyPartial)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesPaperDeploymentPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("full") { return .full(try Dropbox.TeamPoliciesPaperDeploymentPolicyFull.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("partial") { return .partial(try Dropbox.TeamPoliciesPaperDeploymentPolicyPartial.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Dropbox.TeamPoliciesPaperDeploymentPolicyFull.coder.json(value)
                case .partial(let value): try Dropbox.TeamPoliciesPaperDeploymentPolicyPartial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
