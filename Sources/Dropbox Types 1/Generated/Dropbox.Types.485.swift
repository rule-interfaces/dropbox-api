import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicyDisallowedReasonPermissionDenied: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied.Tag

        public init() {
            self.tag = .permissionDenied
        }

        private init(tag: Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionDenied = "permission_denied"
    }
}
