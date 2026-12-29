import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeResellerSupportChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeResellerSupportChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .resellerSupportChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeResellerSupportChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeResellerSupportChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeResellerSupportChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportChangePolicy = "reseller_support_change_policy"
    }
}
