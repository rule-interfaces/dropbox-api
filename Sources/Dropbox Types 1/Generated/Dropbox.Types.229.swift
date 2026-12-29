import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryApps: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryApps.Tag

        public init() {
            self.tag = .apps
        }

        private init(tag: Dropbox.TeamLogEventCategoryApps.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryApps.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryApps {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apps
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryComments: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryComments.Tag

        public init() {
            self.tag = .comments
        }

        private init(tag: Dropbox.TeamLogEventCategoryComments.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryComments.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryComments {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comments
    }
}
