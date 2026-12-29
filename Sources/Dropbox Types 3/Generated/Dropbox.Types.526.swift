import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderReorderPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderReorderPage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderReorderPage
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderReorderPage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderReorderPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderReorderPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderReorderPage = "binder_reorder_page"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderReorderSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderReorderSection.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderReorderSection
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderReorderSection.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderReorderSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderReorderSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderReorderSection = "binder_reorder_section"
    }
}
