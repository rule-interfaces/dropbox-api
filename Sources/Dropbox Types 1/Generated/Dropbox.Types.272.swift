import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}
