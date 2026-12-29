import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorInsufficientQuota.Tag

        public init() {
            self.tag = .insufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationErrorInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insufficientQuota = "insufficient_quota"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorInternalError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorInternalError.Tag

        public init() {
            self.tag = .internalError
        }

        private init(tag: Dropbox.FilesRelocationErrorInternalError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorInternalError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorInternalError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalError = "internal_error"
    }
}
