import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingLinkPolicyDefaultPrivate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingLinkPolicyDefaultPrivate.Tag

        public init() {
            self.tag = .defaultPrivate
        }

        private init(tag: Dropbox.TeamLogSharingLinkPolicyDefaultPrivate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultPrivate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultPrivate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultPrivate = "default_private"
    }
}
