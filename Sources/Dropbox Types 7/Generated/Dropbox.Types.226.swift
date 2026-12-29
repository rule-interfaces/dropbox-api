import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy
        public var previousValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy

        public init(newValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy, previousValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .aiThirdPartySharingDropboxBasePolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy,
            previousValue: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAiThirdPartySharingDropboxBasePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiThirdPartySharingDropboxBasePolicyChangedDetails = "ai_third_party_sharing_dropbox_base_policy_changed_details"
    }
}
