import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryShowcase: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryShowcase.Tag

        public init() {
            self.tag = .showcase
        }

        private init(tag: Dropbox.TeamLogEventCategoryShowcase.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryShowcase.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryShowcase {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcase
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategorySignatures: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategorySignatures.Tag

        public init() {
            self.tag = .signatures
        }

        private init(tag: Dropbox.TeamLogEventCategorySignatures.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategorySignatures.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategorySignatures {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signatures
    }
}
