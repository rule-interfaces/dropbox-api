import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionRelinquishMembership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionRelinquishMembership.Tag

        public init() {
            self.tag = .relinquishMembership
        }

        private init(tag: Dropbox.SharingFolderActionRelinquishMembership.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionRelinquishMembership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionRelinquishMembership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relinquishMembership = "relinquish_membership"
    }
}
