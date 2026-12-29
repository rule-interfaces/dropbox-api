import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasswordResetAllDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasswordResetAllDetails.Tag

        public init() {
            self.tag = .passwordResetAllDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasswordResetAllDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasswordResetAllDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasswordResetAllDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetAllDetails = "password_reset_all_details"
    }
}
