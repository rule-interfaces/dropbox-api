import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasswordChangeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasswordChangeDetails.Tag

        public init() {
            self.tag = .passwordChangeDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasswordChangeDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasswordChangeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasswordChangeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordChangeDetails = "password_change_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasswordResetDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasswordResetDetails.Tag

        public init() {
            self.tag = .passwordResetDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasswordResetDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasswordResetDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasswordResetDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetDetails = "password_reset_details"
    }
}
