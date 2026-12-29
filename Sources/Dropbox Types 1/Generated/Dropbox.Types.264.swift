import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeBoth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeBoth.Tag

        public init() {
            self.tag = .both
        }

        private init(tag: Dropbox.FilesSearchMatchTypeBoth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeBoth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeBoth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case both
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeV2Filename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeV2Filename.Tag

        public init() {
            self.tag = .filename
        }

        private init(tag: Dropbox.FilesSearchMatchTypeV2Filename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeV2Filename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeV2Filename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filename
    }
}
