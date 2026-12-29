import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamBrandingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogTeamBrandingPolicy
        public var previousValue: Dropbox.TeamLogTeamBrandingPolicy

        public init(newValue: Dropbox.TeamLogTeamBrandingPolicy, previousValue: Dropbox.TeamLogTeamBrandingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamBrandingPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogTeamBrandingPolicy, previousValue: Dropbox.TeamLogTeamBrandingPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamBrandingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamBrandingPolicyChangedDetails = "team_branding_policy_changed_details"
    }
}
