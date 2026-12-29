import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaAddExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaAddExceptionDetails.Tag

        public init() {
            self.tag = .tfaAddExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaAddExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaAddExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaAddExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddExceptionDetails = "tfa_add_exception_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaRemoveExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails.Tag

        public init() {
            self.tag = .tfaRemoveExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveExceptionDetails = "tfa_remove_exception_details"
    }
}
