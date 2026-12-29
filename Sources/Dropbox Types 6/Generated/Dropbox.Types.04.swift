public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExternalDriveBackupEligibilityStatus: Hashable, Sendable, JSON.Coded {
        indirect case exceedLicenseCap(Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap)
        indirect case skip(Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip)
        indirect case success(Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("exceed_license_cap") {
                    return .exceedLicenseCap(try Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("skip") { return .skip(try Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .exceedLicenseCap(let value): try Dropbox.TeamLogExternalDriveBackupEligibilityStatusExceedLicenseCap.coder.json(value)
                case .skip(let value): try Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip.coder.json(value)
                case .success(let value): try Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
