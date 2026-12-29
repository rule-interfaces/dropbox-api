import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCameraUploadsPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogCameraUploadsPolicy
        public var previousValue: Dropbox.TeamLogCameraUploadsPolicy

        public init(newValue: Dropbox.TeamLogCameraUploadsPolicy, previousValue: Dropbox.TeamLogCameraUploadsPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .cameraUploadsPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogCameraUploadsPolicy, previousValue: Dropbox.TeamLogCameraUploadsPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCameraUploadsPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cameraUploadsPolicyChangedDetails = "camera_uploads_policy_changed_details"
    }
}
