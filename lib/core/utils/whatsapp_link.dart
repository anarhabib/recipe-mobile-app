/// The link that opens WhatsApp with [text] written out, so the user only
/// picks whom to send it to.
///
/// WhatsApp's own scheme and not `wa.me`: without WhatsApp on the phone it
/// fails, and the app can offer another way instead of a web page.
Uri whatsAppLink(String text) {
  // Not queryParameters, which writes a space as "+".
  return Uri.parse('whatsapp://send?text=${Uri.encodeComponent(text)}');
}
