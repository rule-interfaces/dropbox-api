import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureFileLocking: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureFileLocking.Tag

        public init() {
            self.tag = .fileLocking
        }

        private init(tag: Dropbox.UsersUserFeatureFileLocking.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersUserFeatureFileLocking.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureFileLocking {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLocking = "file_locking"
    }
}
