import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonUserNotAllowedByOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner.Tag

        public init() {
            self.tag = .userNotAllowedByOwner
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userNotAllowedByOwner = "user_not_allowed_by_owner"
    }
}
