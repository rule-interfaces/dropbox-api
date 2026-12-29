import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorDisallowedSharedLinkPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy.Tag

        public init() {
            self.tag = .disallowedSharedLinkPolicy
        }

        private init(tag: Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disallowedSharedLinkPolicy = "disallowed_shared_link_policy"
    }
}
