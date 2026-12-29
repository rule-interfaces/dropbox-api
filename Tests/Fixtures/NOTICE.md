# Notice

`openapi.yaml` in this folder is Dropbox's description of its API, copied from
https://github.com/dropbox/dropbox-api-spec at commit `c6becae09b3a1ef7ffee71f9fe360550c0f2a591` (committed
17 December 2026), where it is `openapi/openapi.yaml`. It was copied on 29 December 2026; it was then still the newest
version there. It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged.

The file was not changed: it is byte-identical to the one at that commit. It names the Dropbox Developer Terms as the
terms of the service; those (version 1.5 of 1 March 2025) let an open source licence go before them.

## What was checked

Dropbox generates its own libraries from the `.stone` files in the same repository. For each of the 267 operations the
description was compared with them: the host, the kind of call (arguments in the body, an upload, a download), whether
there is an argument and a result, and whether the call is deprecated. They agree everywhere.

## What `profile.json` states

No reply, no field and no address of the description is corrected. The profile gives names:

- `x-place` and `operations` read the last word of an address as the call, as Dropbox's own libraries do:
  `/2/files/list_folder/continue` is `files.listFolderContinue`.
- `prefixes` leaves out what Dropbox's tools add to the name of an area, such as `_apiv2` and `_stone_gen`.
- `properties` names the headers `Dropbox-API-Arg`, `Dropbox-API-Result` and `X-Dropbox-Request-Id`.
- `omitted` leaves three headers out of the calls, because the client sends them with each request:
  `Dropbox-API-Select-User`, `Dropbox-API-Select-Admin` and `Dropbox-API-Path-Root`. The values of the last are those of
  the union `PathRoot` in `common.stone`.

## The call without a token

`/2/files/list_folder/longpoll` is `noauth` in `files.stone`. `Dropbox HTTP Client` sends its host,
`notify.dropboxapi.com`, no token and none of the three headers.
