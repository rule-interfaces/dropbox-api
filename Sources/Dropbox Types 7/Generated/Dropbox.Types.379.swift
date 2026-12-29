public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSendForSignaturePolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogSendForSignaturePolicyDisabled)
        indirect case enabled(Dropbox.TeamLogSendForSignaturePolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSendForSignaturePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogSendForSignaturePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogSendForSignaturePolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogSendForSignaturePolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogSendForSignaturePolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
