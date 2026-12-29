import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultFailedUserDataRetrieval: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval.Tag

        public init() {
            self.tag = .failedUserDataRetrieval
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failedUserDataRetrieval = "failed_user_data_retrieval"
    }
}
