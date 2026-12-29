import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonTargetIsSelf: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonTargetIsSelf.Tag

        public init() {
            self.tag = .targetIsSelf
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonTargetIsSelf.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsSelf.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsSelf {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targetIsSelf = "target_is_self"
    }
}
