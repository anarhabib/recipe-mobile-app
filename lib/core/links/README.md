# links

Addresses on our website (`web/`), and what they open in the app.

- `nush_site.dart`: makes the links people send to each other. Change the
  site's address here and in `web/site.json`.
- `link_path.dart`: turns a link into a path of the router.
- `incoming_links.dart`: the links the phone gives the app.

`app/router/link_follower.dart` opens them. Links that sign the user in
(`nush://account`) belong to Supabase and are left alone here.
