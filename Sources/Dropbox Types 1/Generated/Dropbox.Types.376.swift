import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorCannotBeLocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorCannotBeLocked.Tag

        public init() {
            self.tag = .cannotBeLocked
        }

        private init(tag: Dropbox.FilesLockFileErrorCannotBeLocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorCannotBeLocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorCannotBeLocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotBeLocked = "cannot_be_locked"
    }
}
