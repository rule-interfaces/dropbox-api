import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryMembers.Tag

        public init() {
            self.tag = .members
        }

        private init(tag: Dropbox.TeamLogEventCategoryMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case members
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryPaper: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryPaper.Tag

        public init() {
            self.tag = .paper
        }

        private init(tag: Dropbox.TeamLogEventCategoryPaper.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryPaper.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryPaper {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paper
    }
}
