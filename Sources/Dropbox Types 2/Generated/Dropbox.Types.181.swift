import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderRenamePage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderRenamePage.Tag

        public init() {
            self.tag = .binderRenamePage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderRenamePage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderRenamePage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderRenamePage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRenamePage = "binder_rename_page"
    }
}
