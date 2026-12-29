import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureValueFileLocking: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureValueFileLocking.Tag
        public var fileLocking: Dropbox.UsersFileLockingValue

        public init(fileLocking: Dropbox.UsersFileLockingValue) {
            self.fileLocking = fileLocking
            self.tag = .fileLocking
        }

        private init(tag: Dropbox.UsersUserFeatureValueFileLocking.Tag, fileLocking: Dropbox.UsersFileLockingValue) {
            self.tag = tag
            self.fileLocking = fileLocking
        }
    }
}

extension Dropbox.UsersUserFeatureValueFileLocking.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureValueFileLocking {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLocking = "file_locking"
    }
}
