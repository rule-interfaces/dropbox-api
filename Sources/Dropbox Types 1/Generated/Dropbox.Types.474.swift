import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonDeleteAndRecreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate.Tag

        public init() {
            self.tag = .deleteAndRecreate
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteAndRecreate = "delete_and_recreate"
    }
}
