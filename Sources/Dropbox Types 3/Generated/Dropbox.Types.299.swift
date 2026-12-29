import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgResellerSupportChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy.Tag

        public init() {
            self.tag = .resellerSupportChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportChangePolicy = "reseller_support_change_policy"
    }
}
