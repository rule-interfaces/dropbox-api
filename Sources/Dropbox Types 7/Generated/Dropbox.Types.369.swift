public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPaperOfflineModePolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogPaperOfflineModePolicyDefault)
        indirect case disabled(Dropbox.TeamLogPaperOfflineModePolicyDisabled)
        indirect case enabled(Dropbox.TeamLogPaperOfflineModePolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPaperOfflineModePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogPaperOfflineModePolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogPaperOfflineModePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogPaperOfflineModePolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogPaperOfflineModePolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogPaperOfflineModePolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogPaperOfflineModePolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
