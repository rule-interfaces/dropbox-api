import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryPasswords: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryPasswords.Tag

        public init() {
            self.tag = .passwords
        }

        private init(tag: Dropbox.TeamLogEventCategoryPasswords.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryPasswords.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryPasswords {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwords
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryProtect: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryProtect.Tag

        public init() {
            self.tag = .protect
        }

        private init(tag: Dropbox.TeamLogEventCategoryProtect.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryProtect.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryProtect {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protect
    }
}
