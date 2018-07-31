# always include this:
Gollum::Page.send :remove_const, :FORMAT_NAMES if defined? Gollum::Page::FORMAT_NAMES

# remove the original AsciiDoc binding:
Gollum::Markup.formats.delete(:markdown)

# and define your own (".asc" is the new primary extension):
Gollum::Markup.formats[:md] = {
    :name => "Markdown",
    :regexp => /md/
}
