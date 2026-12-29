import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMediaHubDownloadPolicy
        public var previousValue: Dropbox.TeamLogMediaHubDownloadPolicy

        public init(newValue: Dropbox.TeamLogMediaHubDownloadPolicy, previousValue: Dropbox.TeamLogMediaHubDownloadPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .mediaHubDownloadPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogMediaHubDownloadPolicy, previousValue: Dropbox.TeamLogMediaHubDownloadPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubDownloadPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubDownloadPolicyChangedDetails = "media_hub_download_policy_changed_details"
    }
}
