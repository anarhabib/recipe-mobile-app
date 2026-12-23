const link = /^\[(.+)\]\((https:\S+)\)$/;

function readLink(cell) {
  const match = link.exec(cell);
  if (!match) throw new Error(`Expected a [text](link) cell: ${cell}`);

  return { text: match[1], href: match[2] };
}

/** Who took each dish photo, by file name, from `CREDITS.md`. */
export function readCredits(markdown) {
  const rows = markdown
    .split('\n')
    .map((line) => line.trim())
    .filter((line) => line.startsWith('|'))
    .slice(2);

  return new Map(
    rows.map((row) => {
      const [file, original, author, license] = row
        .split('|')
        .slice(1, -1)
        .map((cell) => cell.trim());

      return [
        file,
        { original: readLink(original), author, license: readLink(license) },
      ];
    }),
  );
}
