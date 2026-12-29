import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocChangeSharingPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocChangeSharingPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocChangeSharingPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeSharingPolicy = "paper_doc_change_sharing_policy"
    }
}
