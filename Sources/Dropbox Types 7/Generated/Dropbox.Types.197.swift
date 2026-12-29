import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogDownloadPolicyType
        public var previousValue: Dropbox.TeamLogDownloadPolicyType?

        public init(newValue: Dropbox.TeamLogDownloadPolicyType, previousValue: Dropbox.TeamLogDownloadPolicyType? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedContentChangeDownloadsPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails.Tag, newValue: Dropbox.TeamLogDownloadPolicyType, previousValue: Dropbox.TeamLogDownloadPolicyType?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeDownloadsPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeDownloadsPolicyDetails = "shared_content_change_downloads_policy_details"
    }
}
