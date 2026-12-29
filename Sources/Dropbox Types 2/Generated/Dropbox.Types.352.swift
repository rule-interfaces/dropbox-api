import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignInAsSessionStartDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails.Tag

        public init() {
            self.tag = .signInAsSessionStartDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignInAsSessionStartDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionStartDetails = "sign_in_as_session_start_details"
    }
}
