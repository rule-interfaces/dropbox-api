import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupTypeTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonGroupTypeTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.TeamCommonGroupTypeTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonGroupTypeTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonGroupTypeTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupTypeUserManaged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonGroupTypeUserManaged.Tag

        public init() {
            self.tag = .userManaged
        }

        private init(tag: Dropbox.TeamCommonGroupTypeUserManaged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonGroupTypeUserManaged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonGroupTypeUserManaged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userManaged = "user_managed"
    }
}
