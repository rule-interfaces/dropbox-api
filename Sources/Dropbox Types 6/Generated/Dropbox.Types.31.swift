public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExternalSharingControlsActivationState: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamLogExternalSharingControlsActivationStateActive)
        indirect case disabled(Dropbox.TeamLogExternalSharingControlsActivationStateDisabled)
        indirect case legacy(Dropbox.TeamLogExternalSharingControlsActivationStateLegacy)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExternalSharingControlsActivationState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamLogExternalSharingControlsActivationStateActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogExternalSharingControlsActivationStateDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("legacy") { return .legacy(try Dropbox.TeamLogExternalSharingControlsActivationStateLegacy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamLogExternalSharingControlsActivationStateActive.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogExternalSharingControlsActivationStateDisabled.coder.json(value)
                case .legacy(let value): try Dropbox.TeamLogExternalSharingControlsActivationStateLegacy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
