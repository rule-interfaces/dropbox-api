import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingLinkPolicyDefaultPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingLinkPolicyDefaultPublic.Tag

        public init() {
            self.tag = .defaultPublic
        }

        private init(tag: Dropbox.TeamLogSharingLinkPolicyDefaultPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingLinkPolicyDefaultPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultPublic = "default_public"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingLinkPolicyOnlyPrivate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingLinkPolicyOnlyPrivate.Tag

        public init() {
            self.tag = .onlyPrivate
        }

        private init(tag: Dropbox.TeamLogSharingLinkPolicyOnlyPrivate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingLinkPolicyOnlyPrivate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingLinkPolicyOnlyPrivate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onlyPrivate = "only_private"
    }
}
