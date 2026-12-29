import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonTargetIsIndirectMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember.Tag

        public init() {
            self.tag = .targetIsIndirectMember
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case targetIsIndirectMember = "target_is_indirect_member"
    }
}
