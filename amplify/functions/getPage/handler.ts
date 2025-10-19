import { env } from '$amplify/env/getPageFunction';
import { parseHTMLContent } from '../shared/htmlParser';

export const handler = async (event: any) => {
    const request = new Request(env.API_ENDPOINT, {
        headers: {
            "Content-Type": "application/json",
            Authorization: `Bearer ${env.JWT_TOKEN}`
        }
    })
    const response = await fetch(request);
    const data = await response.json();
    const {
        id,
        title,
        date,
        date_gmt,
        content,
        status
    } = data;

    let parsedContent = parseHTMLContent(content);

    return {
        id: id,
        date: date,
        date_gmt: date_gmt,
        title: title,
        content: parsedContent,
        status: 'publish'
    };
};