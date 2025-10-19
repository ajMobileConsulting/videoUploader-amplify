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

    const figure = $("figure").text()
    const list: ListItem[] = $('ul li')
        .map((_, el) => ({ text: $(el).text().trim() }))
        .get();

    const blockQuotes: BlockQuote[] = $('blockquote p')
        .map((_, el) => ({ text: $(el).text().trim() }))
        .get();

    return {
        figure: figure,
        list: list,
        blockQuotes: []
    };
}