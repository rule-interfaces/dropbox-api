import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonTargetNotActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonTargetNotActive.Tag

        public init() {
            self.tag = .targetNotActive
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonTargetNotActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonTargetNotActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonTargetNotActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targetNotActive = "target_not_active"
    }
}
