import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeStackCrossTeamAccessPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .stackCrossTeamAccessPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeStackCrossTeamAccessPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stackCrossTeamAccessPolicyChanged = "stack_cross_team_access_policy_changed"
    }
}
