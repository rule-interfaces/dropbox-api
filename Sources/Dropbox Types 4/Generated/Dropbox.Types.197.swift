import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseEditComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseEditComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseEditComment
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseEditComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseEditComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseEditComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseEditComment = "showcase_edit_comment"
    }
}
