import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate.Tag

        public init() {
            self.tag = .deleteAndRecreate
        }

        private init(tag: Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteAndRecreate = "delete_and_recreate"
    }
}
