import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRelinquishFolderMembershipErrorGroupAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess.Tag

        public init() {
            self.tag = .groupAccess
        }

        private init(tag: Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAccess = "group_access"
    }
}
