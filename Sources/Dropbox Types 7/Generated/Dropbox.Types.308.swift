import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamExtensionsPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogTeamExtensionsPolicy
        public var previousValue: Dropbox.TeamLogTeamExtensionsPolicy

        public init(newValue: Dropbox.TeamLogTeamExtensionsPolicy, previousValue: Dropbox.TeamLogTeamExtensionsPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamExtensionsPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogTeamExtensionsPolicy, previousValue: Dropbox.TeamLogTeamExtensionsPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamExtensionsPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExtensionsPolicyChangedDetails = "team_extensions_policy_changed_details"
    }
}
