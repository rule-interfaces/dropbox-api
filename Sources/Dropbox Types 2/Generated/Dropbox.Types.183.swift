import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderReorderPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderReorderPage.Tag

        public init() {
            self.tag = .binderReorderPage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderReorderPage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderReorderPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderReorderPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderReorderPage = "binder_reorder_page"
    }
}
