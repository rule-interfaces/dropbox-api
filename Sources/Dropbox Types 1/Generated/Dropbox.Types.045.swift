import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListRevisionsModePath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesListRevisionsModePath.Tag

        public init() {
            self.tag = .path
        }

        private init(tag: Dropbox.FilesListRevisionsModePath.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesListRevisionsModePath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesListRevisionsModePath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListRevisionsModeId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesListRevisionsModeId.Tag

        public init() {
            self.tag = .id
        }

        private init(tag: Dropbox.FilesListRevisionsModeId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesListRevisionsModeId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesListRevisionsModeId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case id
    }
}
