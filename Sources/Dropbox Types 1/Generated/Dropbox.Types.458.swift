import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderAccessErrorInvalidMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderAccessErrorInvalidMember.Tag

        public init() {
            self.tag = .invalidMember
        }

        private init(tag: Dropbox.SharingSharedFolderAccessErrorInvalidMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderAccessErrorInvalidMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderAccessErrorInvalidMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidMember = "invalid_member"
    }
}
