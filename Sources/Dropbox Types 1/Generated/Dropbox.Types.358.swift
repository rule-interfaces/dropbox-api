import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails.Tag

        public init() {
            self.tag = .dataResidencyMigrationRequestUnsuccessfulDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestUnsuccessfulDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestUnsuccessfulDetails = "data_residency_migration_request_unsuccessful_details"
    }
}
