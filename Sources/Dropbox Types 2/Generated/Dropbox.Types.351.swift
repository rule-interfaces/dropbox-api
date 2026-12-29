import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignInAsSessionEndDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails.Tag

        public init() {
            self.tag = .signInAsSessionEndDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignInAsSessionEndDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionEndDetails = "sign_in_as_session_end_details"
    }
}
