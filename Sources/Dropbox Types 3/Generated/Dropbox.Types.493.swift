import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupChangeMemberRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupChangeMemberRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupChangeMemberRole
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupChangeMemberRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupChangeMemberRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupChangeMemberRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeMemberRole = "group_change_member_role"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupCreate = "group_create"
    }
}
