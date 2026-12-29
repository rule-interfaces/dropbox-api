import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsViewerInfoPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPassPolicy
        public var previousValue: Dropbox.TeamLogPassPolicy

        public init(newValue: Dropbox.TeamLogPassPolicy, previousValue: Dropbox.TeamLogPassPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .viewerInfoPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogPassPolicy, previousValue: Dropbox.TeamLogPassPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsViewerInfoPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewerInfoPolicyChangedDetails = "viewer_info_policy_changed_details"
    }
}
