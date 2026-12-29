import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRelinquishMembership: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRelinquishMembership.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRelinquishMembership
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRelinquishMembership.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRelinquishMembership.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRelinquishMembership {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRelinquishMembership = "shared_content_relinquish_membership"
    }
}
