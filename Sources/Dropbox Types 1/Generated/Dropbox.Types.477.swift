import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceDisallowedReasonUserNotOnTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam.Tag

        public init() {
            self.tag = .userNotOnTeam
        }

        private init(tag: Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userNotOnTeam = "user_not_on_team"
    }
}
