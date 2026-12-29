import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMembershipTypeFree: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMembershipTypeFree.Tag

        public init() {
            self.tag = .free
        }

        private init(tag: Dropbox.TeamLogTeamMembershipTypeFree.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamMembershipTypeFree.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMembershipTypeFree {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case free
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMembershipTypeFull: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMembershipTypeFull.Tag

        public init() {
            self.tag = .full
        }

        private init(tag: Dropbox.TeamLogTeamMembershipTypeFull.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamMembershipTypeFull.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMembershipTypeFull {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case full
    }
}
