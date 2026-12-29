public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSendAndTrackPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogSendAndTrackPolicyDefault)
        indirect case disabled(Dropbox.TeamLogSendAndTrackPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogSendAndTrackPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSendAndTrackPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogSendAndTrackPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogSendAndTrackPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogSendAndTrackPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogSendAndTrackPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogSendAndTrackPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogSendAndTrackPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
