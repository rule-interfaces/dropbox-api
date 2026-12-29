import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFileMembersIndividualResultAccessError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingListFileMembersIndividualResultAccessError.Tag
        public var accessError: Dropbox.SharingSharingFileAccessError

        public init(accessError: Dropbox.SharingSharingFileAccessError) {
            self.accessError = accessError
            self.tag = .accessError
        }

        private init(tag: Dropbox.SharingListFileMembersIndividualResultAccessError.Tag, accessError: Dropbox.SharingSharingFileAccessError) {
            self.tag = tag
            self.accessError = accessError
        }
    }
}

extension Dropbox.SharingListFileMembersIndividualResultAccessError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingListFileMembersIndividualResultAccessError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessError = "access_error"
    }
}
