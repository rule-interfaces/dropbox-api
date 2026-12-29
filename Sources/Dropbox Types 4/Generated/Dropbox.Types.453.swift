import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubProjectRoleReviewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubProjectRoleReviewer.Tag

        public init() {
            self.tag = .reviewer
        }

        private init(tag: Dropbox.TeamLogMediaHubProjectRoleReviewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubProjectRoleReviewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubProjectRoleReviewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reviewer
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubSharedLinkAudienceNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}
