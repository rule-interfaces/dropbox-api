import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMultiTeamIdentityPolicy
        public var previousValue: Dropbox.TeamLogMultiTeamIdentityPolicy?

        public init(newValue: Dropbox.TeamLogMultiTeamIdentityPolicy, previousValue: Dropbox.TeamLogMultiTeamIdentityPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .multiTeamIdentityPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogMultiTeamIdentityPolicy,
            previousValue: Dropbox.TeamLogMultiTeamIdentityPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMultiTeamIdentityPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiTeamIdentityPolicyChangedDetails = "multi_team_identity_policy_changed_details"
    }
}
