import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorBadPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorBadPath.Tag
        public var badPath: Dropbox.SharingSharePathError

        public init(badPath: Dropbox.SharingSharePathError) {
            self.badPath = badPath
            self.tag = .badPath
        }

        private init(tag: Dropbox.SharingShareFolderErrorBadPath.Tag, badPath: Dropbox.SharingSharePathError) {
            self.tag = tag
            self.badPath = badPath
        }
    }
}

extension Dropbox.SharingShareFolderErrorBadPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorBadPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case badPath = "bad_path"
    }
}
