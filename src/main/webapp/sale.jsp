<%@ page import="java.sql.*, java.io.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="bag.css">
    <style type="text/css">
        form {
            max-width: 400px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 10px;
        }
        label {
            font-weight: bold;
        }
        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input::placeholder {
            color: #999;
        }
        .payment-method {
            margin-bottom: 15px;
        }
        input[type="radio"] {
            margin-right: 10px;
        }
        input[type="submit"] {
            background-color: #007bff;
            color: #fff;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <title>Purchase Now</title>
</head>
<body>
    <nav class="navbar navbar-expand-lg bg-body-tertiary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#"> <img alt="" src="images/logo.png" style="height:50px;"></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="main.html">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="main.html">Link</a>
                    </li> 
                </ul>
                <form class="d-flex" role="search">
                    <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
                    <button class="btn btn-outline-success" type="submit">Search</button>
                </form>
            </div>
        </div>
    </nav>
    
    <table id="bagTable" class="table table-striped">
        <thead>
            <tr>
                <th>Cryptoname</th>
                <th>Quantity</th>
                <th>Amount</th>
                <th>Sale</th>
            </tr>
        </thead>
        <tbody>
            <%
                String email = request.getParameter("email");
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/stud_database", "root", "Harsh2507");

                    String sql = "SELECT crypto_name, quantity FROM crypto_status WHERE email = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, email);

                    rs = ps.executeQuery();

                    while (rs.next()) {
                        String cryptoName = rs.getString("crypto_name");
                        int quantity = rs.getInt("quantity");
                        double price = 0.0;

                        switch (cryptoName) {
                            case "Bitcoin":
                                price = 60561.51;
                                break;
                            case "Ethereum":
                                price = 2491.28;
                                break;
                            case "Tether USDt":
                                price = 1.00;
                                break;
                            case "BNB":
                                price = 490.20;
                                break;
                            case "Solana":
                                price = 151.47;
                                break;
                            case "USDC":
                                price = 1.00;
                                break;
                            case "XRP":
                                price = 0.5104;
                                break;
                            case "Toncoin":
                                price = 5.75;
                                break;
                            case "Dogecoin":
                                price = 0.09823;
                                break;
                            case "Cardano":
                                price = 0.334;
                                break;
                            case "TRON":
                                price = 0.1238;
                                break;
                            case "Avalanche":
                                price = 21.15;
                                break;
                            case "Shiba Inu":
                                price = 0.00001357;
                                break;
                            case "Polkadot":
                                price = 4.54;
                                break;
                            case "Bitcoin Cash":
                                price = 320.65;
                                break;
                            case "Chainlink":
                                price = 10.31;
                                break;
                            case "Dai":
                                price = 0.9999;
                                break;
                            case "UNUS SED LEO":
                                price = 5.74;
                                break;
                            case "Litecoin":
                                price = 58.36;
                                break;
                            case "NEAR Protocol":
                                price = 3.74;
                                break;
                            case "Polygon":
                                price = 0.4104;
                                break;
                            case "Kaspa":
                                price = 0.1611;
                                break;
                            case "Internet Computer":
                                price = 7.57;
                                break;
                            case "Uniswap":
                                price = 5.88;
                                break;
                            case "Pepe":
                                price = 0.057986;
                                break;
                            default:
                                price = 0.0;
                        }

                        double amount = price * quantity;

                        out.println("<tr>");
                        out.println("<td>" + cryptoName + "</td>");
                        out.println("<td>" + quantity + "</td>");
                        out.println("<td>$" + String.format("%.2f", amount) + "</td>");
                        out.println("<td>");
                        out.println("<form action='DeleteItemServlet' method='post' style='display:inline; opacity:0.6;'>");
                        out.println("<input type='hidden' name='cryptoName' value='" + cryptoName + "'>");
                        out.println("<input type='hidden' name='email' value='" + email + "'>");
                        out.println("<button type='submit' class='btn btn-primary';'>Sale</button>");
                        out.println("</form>");
                        out.println("</td>");
                        out.println("</tr>");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            %>
        </tbody>
    </table>
    
    <script type="text/javascript" src="sale.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>
