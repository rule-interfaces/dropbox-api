import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentAddLinkPasswordDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails.Tag

        public init() {
            self.tag = .sharedContentAddLinkPasswordDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddLinkPasswordDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddLinkPasswordDetails = "shared_content_add_link_password_details"
    }
}
