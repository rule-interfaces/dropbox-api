import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamSelectiveSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamSelectiveSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamSelectiveSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncPolicyChanged = "team_selective_sync_policy_changed"
    }
}
