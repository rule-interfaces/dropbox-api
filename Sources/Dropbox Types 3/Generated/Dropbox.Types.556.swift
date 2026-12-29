import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeCameraUploadsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .cameraUploadsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeCameraUploadsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cameraUploadsPolicyChanged = "camera_uploads_policy_changed"
    }
}
