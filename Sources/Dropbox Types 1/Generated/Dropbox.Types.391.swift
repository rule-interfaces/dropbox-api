import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkAccessFailureReasonPasswordRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired.Tag

        public init() {
            self.tag = .passwordRequired
        }

        private init(tag: Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonPasswordRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordRequired = "password_required"
    }
}
