import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogShowcaseDownloadPolicy
        public var previousValue: Dropbox.TeamLogShowcaseDownloadPolicy

        public init(newValue: Dropbox.TeamLogShowcaseDownloadPolicy, previousValue: Dropbox.TeamLogShowcaseDownloadPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .showcaseChangeDownloadPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails.Tag, newValue: Dropbox.TeamLogShowcaseDownloadPolicy, previousValue: Dropbox.TeamLogShowcaseDownloadPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseChangeDownloadPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeDownloadPolicyDetails = "showcase_change_download_policy_details"
    }
}
