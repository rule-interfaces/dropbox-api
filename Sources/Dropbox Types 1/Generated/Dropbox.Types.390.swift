import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkAccessFailureReasonEmailVerifyRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired.Tag

        public init() {
            self.tag = .emailVerifyRequired
        }

        private init(tag: Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonEmailVerifyRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailVerifyRequired = "email_verify_required"
    }
}
