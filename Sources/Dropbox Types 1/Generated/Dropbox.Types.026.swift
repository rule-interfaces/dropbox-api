import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsUpdateFileRequestDeadlineNoUpdate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate.Tag

        public init() {
            self.tag = .noUpdate
        }

        private init(tag: Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noUpdate = "no_update"
    }
}
