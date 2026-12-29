import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocSlackShare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocSlackShare.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocSlackShare
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocSlackShare.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocSlackShare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocSlackShare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocSlackShare = "paper_doc_slack_share"
    }
}
