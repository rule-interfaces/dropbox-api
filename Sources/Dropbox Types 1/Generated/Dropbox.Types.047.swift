import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.FilesSaveUrlJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSaveUrlJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
