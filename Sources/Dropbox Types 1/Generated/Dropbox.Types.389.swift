import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkAccessFailureReasonLoginRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired.Tag

        public init() {
            self.tag = .loginRequired
        }

        private init(tag: Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonLoginRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginRequired = "login_required"
    }
}
