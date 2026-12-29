import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileChangeCommentSubscription: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription.Tag

        public init() {
            self.tag = .fileChangeCommentSubscription
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileChangeCommentSubscription {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileChangeCommentSubscription = "file_change_comment_subscription"
    }
}
