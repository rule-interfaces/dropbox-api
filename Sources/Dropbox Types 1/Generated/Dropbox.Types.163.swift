import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryPresentation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryPresentation.Tag

        public init() {
            self.tag = .presentation
        }

        private init(tag: Dropbox.FilesFileCategoryPresentation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryPresentation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryPresentation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case presentation
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryAudio: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryAudio.Tag

        public init() {
            self.tag = .audio
        }

        private init(tag: Dropbox.FilesFileCategoryAudio.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryAudio.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryAudio {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}
