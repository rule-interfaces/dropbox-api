import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonPermissionDenied: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied.Tag

        public init() {
            self.tag = .permissionDenied
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionDenied = "permission_denied"
    }
}
