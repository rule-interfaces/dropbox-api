import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubLinkSharingPolicyNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubLinkSharingPolicyPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubLinkSharingPolicyPublic.Tag

        public init() {
            self.tag = .`public`
        }

        private init(tag: Dropbox.TeamLogMediaHubLinkSharingPolicyPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubLinkSharingPolicyPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubLinkSharingPolicyPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `public`
    }
}
