import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperContentAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperContentAddMember.Tag

        public init() {
            self.tag = .paperContentAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperContentAddMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperContentAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperContentAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentAddMember = "paper_content_add_member"
    }
}
