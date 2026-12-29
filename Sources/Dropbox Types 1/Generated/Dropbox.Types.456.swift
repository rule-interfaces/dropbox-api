import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRelinquishFolderMembershipErrorNoExplicitAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess.Tag

        public init() {
            self.tag = .noExplicitAccess
        }

        private init(tag: Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExplicitAccess = "no_explicit_access"
    }
}
