import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryVideo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryVideo.Tag

        public init() {
            self.tag = .video
        }

        private init(tag: Dropbox.FilesFileCategoryVideo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryVideo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryVideo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryFolder.Tag

        public init() {
            self.tag = .folder
        }

        private init(tag: Dropbox.FilesFileCategoryFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
