import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryGroups: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryGroups.Tag

        public init() {
            self.tag = .groups
        }

        private init(tag: Dropbox.TeamLogEventCategoryGroups.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryGroups.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryGroups {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groups
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryLogins: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryLogins.Tag

        public init() {
            self.tag = .logins
        }

        private init(tag: Dropbox.TeamLogEventCategoryLogins.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryLogins.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryLogins {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logins
    }
}
