import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap.Tag

        public init() {
            self.tag = .exceedLicenseCap
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exceedLicenseCap = "exceed_license_cap"
    }
}
