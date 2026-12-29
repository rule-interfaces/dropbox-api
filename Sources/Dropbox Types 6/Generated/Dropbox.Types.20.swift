public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFileTransfersPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogFileTransfersPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogFileTransfersPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFileTransfersPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogFileTransfersPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogFileTransfersPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogFileTransfersPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogFileTransfersPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
