import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRequestAccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails.Tag
        public var sharedContentLink: String?

        public init(sharedContentLink: String? = nil) {
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedContentRequestAccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails.Tag, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRequestAccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRequestAccessDetails = "shared_content_request_access_details"
    }
}
