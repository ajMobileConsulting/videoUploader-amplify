import * as cheerio from 'cheerio';

export interface ParsedContentObject {
    figure?: string;
    list?: ListItem[];
    blockQuotes?: BlockQuote[];
}

interface ListItem {
    text?: string
}

interface BlockQuote {
    text?: string
}

export function parseHTMLContent(html: string): ParsedContentObject {
    const $ = cheerio.load(html);

    const figure = $('figure img').attr('src') ?? undefined;
    const list: ListItem[] = $('ul.wp-block-list li')
        .map((_, el) => ({ text: $(el).text().trim() }))
        .get();

    const blockQuotes: BlockQuote[] = $('blockquote.wp-block-quote p')
        .map((_, el) => ({ text: $(el).text().trim() }))
        .get();

    const result: ParsedContentObject = {};
    if (figure) result.figure = figure;
    if (list) result.list = list
    if (blockQuotes) result.blockQuotes = blockQuotes

    return result;
}