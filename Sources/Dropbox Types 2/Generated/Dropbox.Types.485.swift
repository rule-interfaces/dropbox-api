import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails.Tag

        public init() {
            self.tag = .sharedContentRemoveLinkPasswordDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveLinkPasswordDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveLinkPasswordDetails = "shared_content_remove_link_password_details"
    }
}
