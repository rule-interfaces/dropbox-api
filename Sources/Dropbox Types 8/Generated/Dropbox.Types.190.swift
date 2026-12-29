import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentViewDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String
        public var sharedContentOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String, sharedContentOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.sharedContentOwner = sharedContentOwner
            self.tag = .sharedContentViewDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedContentViewDetails.Tag,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            sharedContentLink: String,
            sharedContentOwner: Dropbox.TeamLogUserLogInfo?
        ) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.sharedContentOwner = sharedContentOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentViewDetails = "shared_content_view_details"
    }
}
