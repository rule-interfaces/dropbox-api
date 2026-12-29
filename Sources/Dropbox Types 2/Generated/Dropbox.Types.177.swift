import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderAddPage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderAddPage.Tag

        public init() {
            self.tag = .binderAddPage
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderAddPage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderAddPage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderAddPage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddPage = "binder_add_page"
    }
}
