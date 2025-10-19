import { env } from '$amplify/env/wpAuth';

export const handler = async (event: any) => {
  const { id, status, title, content } = event.arguments;

  // Construct the URL
  const url = `${env.API_ENDPOINT}${id}`;

  // Build the fetch with method, headers, and JSON body
  const response = await fetch(url, {
    method: "POST",  // must specify POST (or PUT) when sending a body
    headers: {
      "Content-Type": "application/json",
      "Authorization": `Bearer ${env.JWT_TOKEN}`
    },
    body: JSON.stringify({
      id: id,
      title: title,
      content: content,
      status: status
    })
  });

  // Check response status
  if (!response.ok) {
    // Optionally log/throw so the GraphQL resolver reports an error
    const errorBody = await response.text();
    throw new Error(`WordPress update failed: status ${response.status}, body: ${errorBody}`);
  }

  const data = await response.json();

  return {
    id: data.id,
    title: data.title?.rendered ?? title,
    content: data.content?.rendered ?? content,
    status: data.status ?? status,
    date: data.date,
    date_gmt: data.date_gmt
  };
};