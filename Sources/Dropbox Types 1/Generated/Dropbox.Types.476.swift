import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonRestrictedByTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam.Tag

        public init() {
            self.tag = .restrictedByTeam
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedByTeam = "restricted_by_team"
    }
}
