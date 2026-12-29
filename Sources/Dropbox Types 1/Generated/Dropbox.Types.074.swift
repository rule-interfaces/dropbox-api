import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionRelinquishMembership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionRelinquishMembership.Tag

        public init() {
            self.tag = .relinquishMembership
        }

        private init(tag: Dropbox.SharingFileActionRelinquishMembership.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionRelinquishMembership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionRelinquishMembership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relinquishMembership = "relinquish_membership"
    }
}
