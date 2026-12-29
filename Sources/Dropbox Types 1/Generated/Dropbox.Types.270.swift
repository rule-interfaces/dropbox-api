import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorGroupAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorGroupAccess.Tag

        public init() {
            self.tag = .groupAccess
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorGroupAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorGroupAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorGroupAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAccess = "group_access"
    }
}
