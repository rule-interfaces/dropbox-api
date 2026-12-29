import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}
