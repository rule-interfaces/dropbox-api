import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderAddPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderAddPage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderAddPage
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderAddPage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderAddPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderAddPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddPage = "binder_add_page"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderAddSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderAddSection.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderAddSection
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderAddSection.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderAddSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderAddSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddSection = "binder_add_section"
    }
}
