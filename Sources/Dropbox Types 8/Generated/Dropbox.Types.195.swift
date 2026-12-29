import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkViewDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?
        public var subdomain: String?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil, subdomain: String? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.subdomain = subdomain
            self.tag = .sharedLinkViewDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkViewDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?, subdomain: String?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
            self.subdomain = subdomain
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkViewDetails = "shared_link_view_details"
    }
}
