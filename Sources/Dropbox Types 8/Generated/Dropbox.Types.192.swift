import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkDisableDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkDisableDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .sharedLinkDisableDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkDisableDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDisableDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDisableDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDisableDetails = "shared_link_disable_details"
    }
}
