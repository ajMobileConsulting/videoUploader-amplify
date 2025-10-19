import { env } from '$amplify/env/getPageFunction';
import { parseHTMLContent } from '../shared/htmlParser';

export const handler = async (event: any) => {
  try {
    console.log("🔹 Incoming event:", JSON.stringify(event));

    const id = event.arguments?.id;
    if (!id) throw new Error('Missing page ID');

    const url = `${env.API_ENDPOINT}${id}`;
    console.log("🔹 Fetching URL:", url);

    const response = await fetch(url, {
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${env.JWT_TOKEN}`,
      },
    });

    console.log("🔹 Response status:", response.status);

    if (!response.ok) {
      const text = await response.text();
      throw new Error(`Failed to fetch page: ${response.status} - ${text}`);
    }

    const data = await response.json();
    console.log("🔹 Raw data keys:", Object.keys(data));

    // Defensive check
    if (!data.content?.rendered) {
      console.warn("⚠️ No rendered content found in page:", data);
    }

    const parsedContent = parseHTMLContent(data.content?.rendered ?? '');
    console.log("🔹 Parsed content:", parsedContent);

    return {
      id: data.id,
      title: data.title?.rendered ?? '',
      date: data.date,
      date_gmt: data.date_gmt,
      status: data.status,
      content: parsedContent,
    };
  } catch (error: any) {
    console.error("❌ Error in getPageFunction:", error);
    return { error: error.message ?? "Unknown error" };
  }
};