public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMemberAddResult: Hashable, Sendable, JSON.Coded {
        indirect case teamLicenseLimit(Dropbox.TeamMemberAddResultTeamLicenseLimit)
        indirect case freeTeamMemberLimitReached(Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached)
        indirect case userAlreadyOnTeam(Dropbox.TeamMemberAddResultUserAlreadyOnTeam)
        indirect case userOnAnotherTeam(Dropbox.TeamMemberAddResultUserOnAnotherTeam)
        indirect case userAlreadyPaired(Dropbox.TeamMemberAddResultUserAlreadyPaired)
        indirect case userMigrationFailed(Dropbox.TeamMemberAddResultUserMigrationFailed)
        indirect case duplicateExternalMemberId(Dropbox.TeamMemberAddResultDuplicateExternalMemberId)
        indirect case duplicateMemberPersistentId(Dropbox.TeamMemberAddResultDuplicateMemberPersistentId)
        indirect case persistentIdDisabled(Dropbox.TeamMemberAddResultPersistentIdDisabled)
        indirect case userCreationFailed(Dropbox.TeamMemberAddResultUserCreationFailed)
        indirect case success(Dropbox.TeamMemberAddResultSuccess)
        case other(JSON)
    }
}

extension Dropbox.TeamMemberAddResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamMemberAddResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_license_limit") { return .teamLicenseLimit(try Dropbox.TeamMemberAddResultTeamLicenseLimit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("free_team_member_limit_reached") {
                    return .freeTeamMemberLimitReached(try Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_already_on_team") { return .userAlreadyOnTeam(try Dropbox.TeamMemberAddResultUserAlreadyOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_on_another_team") { return .userOnAnotherTeam(try Dropbox.TeamMemberAddResultUserOnAnotherTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_already_paired") { return .userAlreadyPaired(try Dropbox.TeamMemberAddResultUserAlreadyPaired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_migration_failed") { return .userMigrationFailed(try Dropbox.TeamMemberAddResultUserMigrationFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("duplicate_external_member_id") {
                    return .duplicateExternalMemberId(try Dropbox.TeamMemberAddResultDuplicateExternalMemberId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("duplicate_member_persistent_id") {
                    return .duplicateMemberPersistentId(try Dropbox.TeamMemberAddResultDuplicateMemberPersistentId.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("persistent_id_disabled") { return .persistentIdDisabled(try Dropbox.TeamMemberAddResultPersistentIdDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_creation_failed") { return .userCreationFailed(try Dropbox.TeamMemberAddResultUserCreationFailed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamLicenseLimit(let value): try Dropbox.TeamMemberAddResultTeamLicenseLimit.coder.json(value)
                case .freeTeamMemberLimitReached(let value): try Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached.coder.json(value)
                case .userAlreadyOnTeam(let value): try Dropbox.TeamMemberAddResultUserAlreadyOnTeam.coder.json(value)
                case .userOnAnotherTeam(let value): try Dropbox.TeamMemberAddResultUserOnAnotherTeam.coder.json(value)
                case .userAlreadyPaired(let value): try Dropbox.TeamMemberAddResultUserAlreadyPaired.coder.json(value)
                case .userMigrationFailed(let value): try Dropbox.TeamMemberAddResultUserMigrationFailed.coder.json(value)
                case .duplicateExternalMemberId(let value): try Dropbox.TeamMemberAddResultDuplicateExternalMemberId.coder.json(value)
                case .duplicateMemberPersistentId(let value): try Dropbox.TeamMemberAddResultDuplicateMemberPersistentId.coder.json(value)
                case .persistentIdDisabled(let value): try Dropbox.TeamMemberAddResultPersistentIdDisabled.coder.json(value)
                case .userCreationFailed(let value): try Dropbox.TeamMemberAddResultUserCreationFailed.coder.json(value)
                case .success(let value): try Dropbox.TeamMemberAddResultSuccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
