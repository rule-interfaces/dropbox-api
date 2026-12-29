import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDropboxPasswordsExportedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails.Tag
        public var platform: String

        public init(platform: String) {
            self.platform = platform
            self.tag = .dropboxPasswordsExportedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails.Tag, platform: String) {
            self.tag = tag
            self.platform = platform
        }
    }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDropboxPasswordsExportedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsExportedDetails = "dropbox_passwords_exported_details"
    }
}
