import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderRenamePage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderRenamePage.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderRenamePage
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderRenamePage.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderRenamePage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderRenamePage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRenamePage = "binder_rename_page"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeBinderRenameSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeBinderRenameSection.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .binderRenameSection
        }

        private init(tag: Dropbox.TeamLogEventTypeBinderRenameSection.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeBinderRenameSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeBinderRenameSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRenameSection = "binder_rename_section"
    }
}
