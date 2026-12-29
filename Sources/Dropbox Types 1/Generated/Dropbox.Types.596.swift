import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAlertRecipientsSettingTypeInvalid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAlertRecipientsSettingTypeInvalid.Tag

        public init() {
            self.tag = .invalid
        }

        private init(tag: Dropbox.TeamLogAlertRecipientsSettingTypeInvalid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeInvalid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeInvalid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalid
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAlertRecipientsSettingTypeNone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAlertRecipientsSettingTypeNone.Tag

        public init() {
            self.tag = .none
        }

        private init(tag: Dropbox.TeamLogAlertRecipientsSettingTypeNone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeNone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeNone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
