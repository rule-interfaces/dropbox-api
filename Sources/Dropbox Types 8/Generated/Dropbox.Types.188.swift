import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentCopyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentCopyDetails.Tag
        public var destinationPath: String
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String
        public var sharedContentOwner: Dropbox.TeamLogUserLogInfo?

        public init(destinationPath: String, sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String, sharedContentOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.destinationPath = destinationPath
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.sharedContentOwner = sharedContentOwner
            self.tag = .sharedContentCopyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedContentCopyDetails.Tag,
            destinationPath: String,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            sharedContentLink: String,
            sharedContentOwner: Dropbox.TeamLogUserLogInfo?
        ) {
            self.tag = tag
            self.destinationPath = destinationPath
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.sharedContentOwner = sharedContentOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentCopyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentCopyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentCopyDetails = "shared_content_copy_details"
    }
}
