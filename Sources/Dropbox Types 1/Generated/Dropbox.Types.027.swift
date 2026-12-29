import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsUpdateFileRequestDeadlineUpdate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate.Tag

        public init() {
            self.tag = .update
        }

        private init(tag: Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}
