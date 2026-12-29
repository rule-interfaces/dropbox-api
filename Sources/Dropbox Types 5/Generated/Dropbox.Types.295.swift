public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminConsoleAppPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allow(Dropbox.TeamLogAdminConsoleAppPolicyAllow)
        indirect case block(Dropbox.TeamLogAdminConsoleAppPolicyBlock)
        indirect case `default`(Dropbox.TeamLogAdminConsoleAppPolicyDefault)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminConsoleAppPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allow") { return .allow(try Dropbox.TeamLogAdminConsoleAppPolicyAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("block") { return .block(try Dropbox.TeamLogAdminConsoleAppPolicyBlock.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogAdminConsoleAppPolicyDefault.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Dropbox.TeamLogAdminConsoleAppPolicyAllow.coder.json(value)
                case .block(let value): try Dropbox.TeamLogAdminConsoleAppPolicyBlock.coder.json(value)
                case .`default`(let value): try Dropbox.TeamLogAdminConsoleAppPolicyDefault.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
