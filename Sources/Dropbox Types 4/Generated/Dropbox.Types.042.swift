import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocChangeSubscription: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocChangeSubscription.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocChangeSubscription
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocChangeSubscription.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocChangeSubscription.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocChangeSubscription {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeSubscription = "paper_doc_change_subscription"
    }
}
