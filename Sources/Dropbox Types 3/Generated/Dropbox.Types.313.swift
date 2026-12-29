import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy.Tag

        public init() {
            self.tag = .showcaseChangeExternalSharingPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseChangeExternalSharingPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeExternalSharingPolicy = "showcase_change_external_sharing_policy"
    }
}
