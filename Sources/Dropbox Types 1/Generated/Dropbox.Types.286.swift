import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonPermissionDenied: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonPermissionDenied.Tag

        public init() {
            self.tag = .permissionDenied
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonPermissionDenied.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonPermissionDenied.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonPermissionDenied {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionDenied = "permission_denied"
    }
}
