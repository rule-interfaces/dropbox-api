import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupRemoveMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupRemoveMember
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupRemoveMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupRemoveMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupRemoveMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRemoveMember = "group_remove_member"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupRename.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupRename
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupRename.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRename = "group_rename"
    }
}
