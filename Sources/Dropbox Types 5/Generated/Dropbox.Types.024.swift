public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamFeature: Hashable, Sendable, JSON.Coded {
        indirect case uploadApiRateLimit(Dropbox.TeamFeatureUploadApiRateLimit)
        indirect case hasTeamSharedDropbox(Dropbox.TeamFeatureHasTeamSharedDropbox)
        indirect case hasTeamFileEvents(Dropbox.TeamFeatureHasTeamFileEvents)
        indirect case hasTeamSelectiveSync(Dropbox.TeamFeatureHasTeamSelectiveSync)
        indirect case hasDistinctMemberHomes(Dropbox.TeamFeatureHasDistinctMemberHomes)
        case other(JSON)
    }
}

extension Dropbox.TeamFeature {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("upload_api_rate_limit") { return .uploadApiRateLimit(try Dropbox.TeamFeatureUploadApiRateLimit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_shared_dropbox") { return .hasTeamSharedDropbox(try Dropbox.TeamFeatureHasTeamSharedDropbox.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_file_events") { return .hasTeamFileEvents(try Dropbox.TeamFeatureHasTeamFileEvents.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_team_selective_sync") { return .hasTeamSelectiveSync(try Dropbox.TeamFeatureHasTeamSelectiveSync.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("has_distinct_member_homes") { return .hasDistinctMemberHomes(try Dropbox.TeamFeatureHasDistinctMemberHomes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uploadApiRateLimit(let value): try Dropbox.TeamFeatureUploadApiRateLimit.coder.json(value)
                case .hasTeamSharedDropbox(let value): try Dropbox.TeamFeatureHasTeamSharedDropbox.coder.json(value)
                case .hasTeamFileEvents(let value): try Dropbox.TeamFeatureHasTeamFileEvents.coder.json(value)
                case .hasTeamSelectiveSync(let value): try Dropbox.TeamFeatureHasTeamSelectiveSync.coder.json(value)
                case .hasDistinctMemberHomes(let value): try Dropbox.TeamFeatureHasDistinctMemberHomes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
