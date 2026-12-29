import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMultiTeamIdentityPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged.Tag

        public init() {
            self.tag = .multiTeamIdentityPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMultiTeamIdentityPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiTeamIdentityPolicyChanged = "multi_team_identity_policy_changed"
    }
}
