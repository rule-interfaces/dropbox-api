public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPreviewsAiPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogPreviewsAiPolicyDefault)
        indirect case disabled(Dropbox.TeamLogPreviewsAiPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogPreviewsAiPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPreviewsAiPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogPreviewsAiPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogPreviewsAiPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogPreviewsAiPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogPreviewsAiPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogPreviewsAiPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogPreviewsAiPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
