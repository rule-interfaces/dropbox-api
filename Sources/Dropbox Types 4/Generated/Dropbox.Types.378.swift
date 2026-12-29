import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberStatusActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberStatusActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamLogMemberStatusActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberStatusActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberStatusActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberStatusInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberStatusInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamLogMemberStatusInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberStatusInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberStatusInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}
