import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder.Tag

        public init() {
            self.tag = .restrictedBySharedFolder
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedBySharedFolder = "restricted_by_shared_folder"
    }
}
