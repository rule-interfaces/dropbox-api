public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingViewerInfoPolicyRequest: Hashable, Sendable, JSON.Coded {
        indirect case enabled(Dropbox.SharingViewerInfoPolicyEnabled)
        indirect case disabled(Dropbox.SharingViewerInfoPolicyDisabled)
        case other(JSON)
    }
}

extension Dropbox.SharingViewerInfoPolicyRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.SharingViewerInfoPolicyEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.SharingViewerInfoPolicyDisabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enabled(let value): try Dropbox.SharingViewerInfoPolicyEnabled.coder.json(value)
                case .disabled(let value): try Dropbox.SharingViewerInfoPolicyDisabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
