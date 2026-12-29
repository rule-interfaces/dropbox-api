import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails.Tag
        public var newValue: Dropbox.SharingViewerInfoPolicy
        public var previousValue: Dropbox.SharingViewerInfoPolicy?

        public init(newValue: Dropbox.SharingViewerInfoPolicy, previousValue: Dropbox.SharingViewerInfoPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedContentChangeViewerInfoPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails.Tag, newValue: Dropbox.SharingViewerInfoPolicy, previousValue: Dropbox.SharingViewerInfoPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeViewerInfoPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeViewerInfoPolicyDetails = "shared_content_change_viewer_info_policy_details"
    }
}
