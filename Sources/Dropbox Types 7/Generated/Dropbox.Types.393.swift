public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogStackCrossTeamAccessPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allowed(Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed)
        indirect case `default`(Dropbox.TeamLogStackCrossTeamAccessPolicyDefault)
        indirect case disallowed(Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed)
        case other(JSON)
    }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allowed") { return .allowed(try Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogStackCrossTeamAccessPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disallowed") { return .disallowed(try Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allowed(let value): try Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed.coder.json(value)
                case .`default`(let value): try Dropbox.TeamLogStackCrossTeamAccessPolicyDefault.coder.json(value)
                case .disallowed(let value): try Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
