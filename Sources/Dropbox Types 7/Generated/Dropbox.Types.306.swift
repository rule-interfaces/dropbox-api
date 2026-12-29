import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogStackCrossTeamAccessPolicy
        public var previousValue: Dropbox.TeamLogStackCrossTeamAccessPolicy?

        public init(newValue: Dropbox.TeamLogStackCrossTeamAccessPolicy, previousValue: Dropbox.TeamLogStackCrossTeamAccessPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .stackCrossTeamAccessPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogStackCrossTeamAccessPolicy,
            previousValue: Dropbox.TeamLogStackCrossTeamAccessPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsStackCrossTeamAccessPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stackCrossTeamAccessPolicyChangedDetails = "stack_cross_team_access_policy_changed_details"
    }
}
