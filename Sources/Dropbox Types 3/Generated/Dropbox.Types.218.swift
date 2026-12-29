import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkView.Tag

        public init() {
            self.tag = .sharedLinkView
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkView.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkView = "shared_link_view"
    }
}
