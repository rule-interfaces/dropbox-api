import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkCreateDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkCreateDetails.Tag
        public var sharedLinkAccessLevel: Dropbox.TeamLogSharedLinkAccessLevel?
        public var subdomain: String?

        public init(sharedLinkAccessLevel: Dropbox.TeamLogSharedLinkAccessLevel? = nil, subdomain: String? = nil) {
            self.sharedLinkAccessLevel = sharedLinkAccessLevel
            self.subdomain = subdomain
            self.tag = .sharedLinkCreateDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkCreateDetails.Tag, sharedLinkAccessLevel: Dropbox.TeamLogSharedLinkAccessLevel?, subdomain: String?) {
            self.tag = tag
            self.sharedLinkAccessLevel = sharedLinkAccessLevel
            self.subdomain = subdomain
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkCreateDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkCreateDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkCreateDetails = "shared_link_create_details"
    }
}
