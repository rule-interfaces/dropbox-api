import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy
        public var previousValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy?

        public init(newValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy, previousValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamMemberStorageRequestPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy,
            previousValue: Dropbox.TeamLogTeamMemberStorageRequestPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMemberStorageRequestPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberStorageRequestPolicyChangedDetails = "team_member_storage_request_policy_changed_details"
    }
}
