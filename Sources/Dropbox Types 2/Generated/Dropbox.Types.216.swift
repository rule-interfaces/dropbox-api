import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCameraUploadsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged.Tag

        public init() {
            self.tag = .cameraUploadsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCameraUploadsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cameraUploadsPolicyChanged = "camera_uploads_policy_changed"
    }
}
