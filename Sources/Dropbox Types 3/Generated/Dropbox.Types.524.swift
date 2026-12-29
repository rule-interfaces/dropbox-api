import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderRemovePage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderRemovePage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderRemovePage
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderRemovePage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderRemovePage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderRemovePage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemovePage = "binder_remove_page"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderRemoveSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderRemoveSection.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderRemoveSection
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderRemoveSection.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderRemoveSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderRemoveSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemoveSection = "binder_remove_section"
    }
}
