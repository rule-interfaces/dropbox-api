public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogContentDeletionProtectionPolicy: Hashable, Sendable, JSON.Coded {
        indirect case off(Dropbox.TeamLogContentDeletionProtectionPolicyOff)
        indirect case onAboveThreshold(Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold)
        indirect case onAllFiles(Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles)
        case other(JSON)
    }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamLogContentDeletionProtectionPolicyOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("on_above_threshold") {
                    return .onAboveThreshold(try Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("on_all_files") { return .onAllFiles(try Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try Dropbox.TeamLogContentDeletionProtectionPolicyOff.coder.json(value)
                case .onAboveThreshold(let value): try Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold.coder.json(value)
                case .onAllFiles(let value): try Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
