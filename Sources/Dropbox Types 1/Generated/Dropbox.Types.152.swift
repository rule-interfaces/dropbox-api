import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailModeBestfit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailModeBestfit.Tag

        public init() {
            self.tag = .bestfit
        }

        private init(tag: Dropbox.FilesThumbnailModeBestfit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailModeBestfit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailModeBestfit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bestfit
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailModeFitoneBestfit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesThumbnailModeFitoneBestfit.Tag

        public init() {
            self.tag = .fitoneBestfit
        }

        private init(tag: Dropbox.FilesThumbnailModeFitoneBestfit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesThumbnailModeFitoneBestfit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesThumbnailModeFitoneBestfit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fitoneBestfit = "fitone_bestfit"
    }
}
