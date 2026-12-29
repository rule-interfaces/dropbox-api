import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseChangeExternalSharingPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseChangeExternalSharingPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeExternalSharingPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeExternalSharingPolicy = "showcase_change_external_sharing_policy"
    }
}
