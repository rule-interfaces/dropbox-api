public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogCameraUploadsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogCameraUploadsPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogCameraUploadsPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogCameraUploadsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogCameraUploadsPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogCameraUploadsPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogCameraUploadsPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogCameraUploadsPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
