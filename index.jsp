
<%@ page import="java.net.*" %>
<%@ page import="java.net.http.*" %>
<%@ page import="org.json.*" %>

<html>
    <head>
        <title>Multiple Currency App</title>
        <style>
            * {
                font-size:40px;
                text-align:center;
            }
            body {
                background-color:linen;
            }
        </style>
    </head>
    <body>
        <h1>Multiple Currency Converter App</h1>

        <form method="POST">
            <input type="number"
                step="0.01"
                name="amt"
                placeholder="Enter Amount"
                required
            />
            <br/><br/>

            <label>Source</label>
            <select name="src">
                <option value="USD">USD</option>
                <option value="INR">INR</option>
                <option value="GBP">GBP</option>
                <option value="EUR">EUR</option>
                <option value="SGD">SGD</option>
            </select>

            <label>Destination</label>
            <select name="dest">
                <option value="USD">USD</option>
                <option value="INR">INR</option>
                <option value="GBP">GBP</option>
                <option value="EUR">EUR</option>
                <option value="SGD">SGD</option>
            </select>

            <input type="submit"
                value="Convert"
                name="btn"
            />
        </form>

        <%
            if(request.getParameter("btn") != null)
            {
                try
                {
                    double amt = Double.parseDouble(request.getParameter("amt"));

                    String src = request.getParameter("src");
                    String dest = request.getParameter("dest");

                    String apiUrl = "https://api.exchangerate-api.com/v4/latest/" + src;

                    HttpClient client = HttpClient.newHttpClient();

                    HttpRequest req = HttpRequest.newBuilder()
                        .uri(URI.create(apiUrl))
                        .GET()
                        .build();

                    HttpResponse<String> res = client.send(
                        req, HttpResponse.BodyHandlers.ofString()
                    );

                    String jsonData = res.body();

                    JSONObject jo = new JSONObject(jsonData);
                    JSONObject rates = jo.getJSONObject("rates");

                    double RATE = rates.getDouble(dest);

                    double famt = amt * RATE;

                    String msg = amt + " in " + src + " = "
                        + String.format("%.2f", famt) + " in " + dest;

                    out.println(msg);
                }
                catch(NumberFormatException e)
                {
                    out.println("Amount should be in numbers only");
                }
                catch(Exception e)
                {
                    out.println("Issue: " + e);
                }
            }
        %>

    </body>
</html>
