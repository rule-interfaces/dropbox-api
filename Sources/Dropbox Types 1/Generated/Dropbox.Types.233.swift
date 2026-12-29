import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryFileOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryFileOperations.Tag

        public init() {
            self.tag = .fileOperations
        }

        private init(tag: Dropbox.TeamLogEventCategoryFileOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryFileOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryFileOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileOperations = "file_operations"
    }
}
