import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperChangeMemberPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperChangeMemberPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperChangeMemberPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePaperChangeMemberPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperChangeMemberPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperChangeMemberPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberPolicy = "paper_change_member_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePaperChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangePolicy = "paper_change_policy"
    }
}
