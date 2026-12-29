import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkAccessFailureReasonOwnerOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly.Tag

        public init() {
            self.tag = .ownerOnly
        }

        private init(tag: Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonOwnerOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerOnly = "owner_only"
    }
}
