import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRelinquishFolderMembershipErrorMounted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRelinquishFolderMembershipErrorMounted.Tag

        public init() {
            self.tag = .mounted
        }

        private init(tag: Dropbox.SharingRelinquishFolderMembershipErrorMounted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorMounted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRelinquishFolderMembershipErrorMounted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mounted
    }
}
