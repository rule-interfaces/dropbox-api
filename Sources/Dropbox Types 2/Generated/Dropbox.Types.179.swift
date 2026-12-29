import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderRemovePage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderRemovePage.Tag

        public init() {
            self.tag = .binderRemovePage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderRemovePage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderRemovePage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderRemovePage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemovePage = "binder_remove_page"
    }
}
