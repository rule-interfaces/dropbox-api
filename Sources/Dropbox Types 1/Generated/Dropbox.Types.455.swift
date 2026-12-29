import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRelinquishFolderMembershipErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRelinquishFolderMembershipErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingRelinquishFolderMembershipErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}
