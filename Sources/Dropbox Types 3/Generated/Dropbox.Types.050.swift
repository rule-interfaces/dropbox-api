import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperContentCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperContentCreate.Tag

        public init() {
            self.tag = .paperContentCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperContentCreate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperContentCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperContentCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentCreate = "paper_content_create"
    }
}
