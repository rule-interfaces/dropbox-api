import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged.Tag

        public init() {
            self.tag = .teamSelectiveSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamSelectiveSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncPolicyChanged = "team_selective_sync_policy_changed"
    }
}
