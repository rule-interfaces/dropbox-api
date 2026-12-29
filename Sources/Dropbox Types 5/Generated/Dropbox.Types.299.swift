public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogCaptureTranscriptPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogCaptureTranscriptPolicyDefault)
        indirect case disabled(Dropbox.TeamLogCaptureTranscriptPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogCaptureTranscriptPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogCaptureTranscriptPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogCaptureTranscriptPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogCaptureTranscriptPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogCaptureTranscriptPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogCaptureTranscriptPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogCaptureTranscriptPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogCaptureTranscriptPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
