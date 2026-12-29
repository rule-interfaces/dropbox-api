import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileStatusActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileStatusActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.FilesFileStatusActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileStatusActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileStatusActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileStatusDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileStatusDeleted.Tag

        public init() {
            self.tag = .deleted
        }

        private init(tag: Dropbox.FilesFileStatusDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileStatusDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileStatusDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}
