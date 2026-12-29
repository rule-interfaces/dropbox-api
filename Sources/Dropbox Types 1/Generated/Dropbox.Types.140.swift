import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsGracePeriodAlways: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsGracePeriodAlways.Tag

        public init() {
            self.tag = .always
        }

        private init(tag: Dropbox.FileRequestsGracePeriodAlways.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsGracePeriodAlways.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsGracePeriodAlways {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case always
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteModeAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteModeAdd.Tag

        public init() {
            self.tag = .add
        }

        private init(tag: Dropbox.FilesWriteModeAdd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteModeAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteModeAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}
