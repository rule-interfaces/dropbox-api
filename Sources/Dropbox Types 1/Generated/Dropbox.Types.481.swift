import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder.Tag

        public init() {
            self.tag = .restrictedBySharedFolder
        }

        private init(tag: Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedBySharedFolder = "restricted_by_shared_folder"
    }
}
