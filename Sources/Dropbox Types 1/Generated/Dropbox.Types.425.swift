import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonMemberSpaceLimitTypeOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonMemberSpaceLimitTypeOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamCommonMemberSpaceLimitTypeOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonMemberSpaceLimitTypeAlertOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly.Tag

        public init() {
            self.tag = .alertOnly
        }

        private init(tag: Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alertOnly = "alert_only"
    }
}
