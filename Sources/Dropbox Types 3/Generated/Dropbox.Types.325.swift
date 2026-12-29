import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged.Tag

        public init() {
            self.tag = .teamMemberStorageRequestPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMemberStorageRequestPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberStorageRequestPolicyChanged = "team_member_storage_request_policy_changed"
    }
}
