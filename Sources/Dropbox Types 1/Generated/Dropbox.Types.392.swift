import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkAccessFailureReasonTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkAccessFailureReasonTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}
