import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupJoinPolicyUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated.Tag

        public init() {
            self.tag = .groupJoinPolicyUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupJoinPolicyUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupJoinPolicyUpdated = "group_join_policy_updated"
    }
}
