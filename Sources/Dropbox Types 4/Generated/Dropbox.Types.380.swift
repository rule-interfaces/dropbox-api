import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberStatusNotJoined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberStatusNotJoined.Tag

        public init() {
            self.tag = .notJoined
        }

        private init(tag: Dropbox.TeamLogMemberStatusNotJoined.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberStatusNotJoined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberStatusNotJoined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notJoined = "not_joined"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberStatusRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberStatusRemoved.Tag

        public init() {
            self.tag = .removed
        }

        private init(tag: Dropbox.TeamLogMemberStatusRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberStatusRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberStatusRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removed
    }
}
