import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseRequestAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseRequestAccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseRequestAccess
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseRequestAccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseRequestAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseRequestAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseRequestAccess = "showcase_request_access"
    }
}
