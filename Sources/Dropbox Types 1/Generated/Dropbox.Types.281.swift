import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonTargetIsOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonTargetIsOwner.Tag

        public init() {
            self.tag = .targetIsOwner
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonTargetIsOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targetIsOwner = "target_is_owner"
    }
}
