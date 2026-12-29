import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRemoveActionTypeDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRemoveActionTypeDelete.Tag

        public init() {
            self.tag = .delete
        }

        private init(tag: Dropbox.TeamLogMemberRemoveActionTypeDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRemoveActionTypeDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRemoveActionTypeDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRemoveActionTypeLeave: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRemoveActionTypeLeave.Tag

        public init() {
            self.tag = .leave
        }

        private init(tag: Dropbox.TeamLogMemberRemoveActionTypeLeave.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRemoveActionTypeLeave.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRemoveActionTypeLeave {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leave
    }
}
