import { util } from "@aws-appsync/utils";
// import { env } from '$amplify/env/wpAuth';

export function request(ctx) {
    const {
        id,
        status,
        title,
        content
    } = ctx.arguments;

    //  const jwt = env.JWT_TOKEN;
    

    return {
        method: "POST",
        resourcePath: `/wp-json/wp/v2/pages/${id}`,
        params: {
            headers: {
                "Content-Type": "application/json",
                // "Authorization": `Bearer ${jwt}`
            },
            body: {
                id: id,
                title: title,
                content: content,
                status: status,
            },
        },
    };
}

export function response(ctx) {
    if (ctx.error) {
        return util.error(ctx.error.message, ctx.error.type);
    }
    // Check HTTP code
    if (ctx.result.statusCode === 200) {
        // return JSON.parse(ctx.result.body);
        const data = JSON.parse(ctx.result.body);
        // const data = JSON.parse(body);
        // let status = data.status
        // if (typeof status === "string") {
        //     status = status.toUpperCase();
        // }
        // const allowed = ["PUBLISH", "FUTURE", "DRAFT", "PENDING", "PRIVATE"];
        // if (!allowed.includes(status)) {
        //     status = null;
        // }

        return {
            id: data.id,
            title: data.title.rendered,
            date: data.date,
            date_gmt: data.date_gmt,
            content: data.content.rendered,
            status: data.status
        }
    } else {
        return util.appendError(ctx.result.body, ctx.result.statusCode);
    }

}