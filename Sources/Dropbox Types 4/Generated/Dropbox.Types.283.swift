import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMemberStorageRequestPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMemberStorageRequestPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMemberStorageRequestPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberStorageRequestPolicyChanged = "team_member_storage_request_policy_changed"
    }
}
