import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupJoinPolicyUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupJoinPolicyUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupJoinPolicyUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupJoinPolicyUpdated = "group_join_policy_updated"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupMoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupMoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupMoved
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupMoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupMoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupMoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMoved = "group_moved"
    }
}
