import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileResultEntryFailure.Tag
        public var failure: Dropbox.FilesLockFileError

        public init(failure: Dropbox.FilesLockFileError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesLockFileResultEntryFailure.Tag, failure: Dropbox.FilesLockFileError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesLockFileResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}
