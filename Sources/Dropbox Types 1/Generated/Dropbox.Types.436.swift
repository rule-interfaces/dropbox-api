import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorAccessRestricted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorAccessRestricted.Tag

        public init() {
            self.tag = .accessRestricted
        }

        private init(tag: Dropbox.FilesWriteErrorAccessRestricted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorAccessRestricted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorAccessRestricted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessRestricted = "access_restricted"
    }
}
