public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogCaptureTeamSpacePolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogCaptureTeamSpacePolicyDisabled)
        indirect case enabled(Dropbox.TeamLogCaptureTeamSpacePolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogCaptureTeamSpacePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogCaptureTeamSpacePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogCaptureTeamSpacePolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogCaptureTeamSpacePolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogCaptureTeamSpacePolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
