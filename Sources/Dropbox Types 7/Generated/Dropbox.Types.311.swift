import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogTeamSelectiveSyncPolicy
        public var previousValue: Dropbox.TeamLogTeamSelectiveSyncPolicy

        public init(newValue: Dropbox.TeamLogTeamSelectiveSyncPolicy, previousValue: Dropbox.TeamLogTeamSelectiveSyncPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamSelectiveSyncPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogTeamSelectiveSyncPolicy,
            previousValue: Dropbox.TeamLogTeamSelectiveSyncPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamSelectiveSyncPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncPolicyChangedDetails = "team_selective_sync_policy_changed_details"
    }
}
