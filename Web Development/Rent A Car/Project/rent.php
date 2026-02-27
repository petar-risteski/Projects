<?php
require_once "pdo.php";

if ($_SERVER['REQUEST_METHOD'] === 'POST' &&
 isset($_POST['first_name']) && isset($_POST['last_name']) &&
 isset($_POST['email']) && isset($_POST['vehicle']) &&
 isset($_POST['from_date']) && isset($_POST['to_date'])) {
 try {
 $sql = "INSERT INTO student (first_name, last_name, email, vehicle, from_date, to_date)
 VALUES (:fname, :lname, :email, :vehicle, :fdate, :tdate)";
 $stmt = $pdo->prepare($sql);
 $stmt->execute(array(
 ':fname' => $_POST['first_name'],
 ':lname' => $_POST['last_name'],
 ':email' => $_POST['email'],
 ':vehicle' => $_POST['vehicle'],
 ':fdate' => $_POST['f_date'],
 ':tdate' => $_POST['t_date']
 ));

 $_SESSION['success'] = "Booking added successfully!";
 header("Location: rent.php");
 exit();
 } catch(PDOException $e) {
 $_SESSION['error'] = "Error adding booking: " . $e ->getMessage();
 error_log("rent.php, SQL error=".$e ->getMessage());
 header("Location: rent.php");
 exit();

}
}
?>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rent a Car Royal</title>
    <link rel="icon" href="media/icon1.png">
    <link rel="stylesheet" href="style.css"> 
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        #mainrent{
            display: block;
            padding-top: 2%;
            padding-bottom: 5%;
        }
        #table{
            margin-top: 5%;
            margin-left: 5%;
            margin-right: 5%;
            margin-bottom: 1%;
            padding-left: 5%;
            padding-right: 5%;
            padding-top: 5%;
            padding-bottom: 2%;
            background: rgba(236, 236, 236, 0.838);
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #f4f4f4;
        }
        td{
            background-color:rgb(202, 202, 202);
        }
        form {
            background-color:rgba(236, 236, 236, 0.838);
            margin-left: 5%;
            margin-right: 5%;
            margin-bottom: 5%;
            padding: 5%;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"],
        input[type="email"],
        input[type="date"],
        select {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            background-color: rgb(223, 6, 64);
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"]:hover {
            color: black;
        }
        #subtitle{
            margin-top: -2%;
            margin-left: 40%;
            margin-right: 40%;
        }
        #goback{
            background-color: rgb(223, 6, 64);
            border-radius: 20px;
            padding: 10px 12px;
            margin-left: 90%;
            text-decoration: none;
            color: white;
        }
        #goback:hover{
            color: black;
        }
    </style>
</head>
<body>
    <header>
        <img src="media/logo.png" alt="logo" id="logo">
        <h1 id="title">Rent a Car Royal</h1>
        <nav>
            <a href="homepage.php" id="navH">Home</a>
            <a href="vehicles.php" id="navV">Vehicles</a>
            <a href="#footer" id="navC">Contact</a>
        </nav>
    </header>
    <main id="mainrent">
        <section id="table">
            <a href="vehicles.php" id="goback">Go Back</a>
            <?php
                try {
                    $stmt = $pdo->query("SELECT * FROM booking");
                    if ($stmt->rowCount() > 0) {
                        echo '<h3>Current Rent List</h3><br>';
                        echo '<table>
                          <tr>
                               <th>ID</th>
                                <th>First Name</th>
                                <th>Last Name</th>
                                <th>Email</th>
                                <th>Vehicle</th>
                                <th>From Date</th>
                                <th>To Date</th>
                            </tr>';
                            while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                            echo '<tr>';
                                echo '<td>' . htmlentities($row['client_id']) . '</td>';
                                echo '<td>' . htmlentities($row['first_name']) . '</td>';
                                echo '<td>' . htmlentities($row['last_name']) . '</td>';
                                echo '<td>' . htmlentities($row['email']) . '</td>';
                                echo '<td>' . htmlentities($row['vehicle']) . '</td>';
                                echo '<td>' . htmlentities($row['from_date']) . '</td>';
                                echo '<td>' . htmlentities($row['to_date']) . '</td>';
                            echo '</tr>';
                            }
                        echo '</table>';
                    } else {
                        echo "<p>No rents found in the database.</p>";
                    }
                } catch(PDOException $e) {
                echo "<p class='error'>Query failed: " . $e->getMessage() . "</p>";
                error_log("rent.php, SQL error=".$e->getMessage());
                }
            ?>
        </section>
        <section id="addrent">
            <form method="post">
                <h3 id="subtitle">Enter your data to rent</h3>
                <div>
                    <label for="first_name">First Name:</label>
                    <input type="text" name="first_name" id="first_name" required>
                </div>
                <div>
                    <label for="last_name">Last Name:</label>
                    <input type="text" name="last_name" id="last_name" required>
                </div>
                <div>
                    <label for="email">Email:</label>
                    <input type="email" name="email" id="email" required>
                </div>
                <div>
                    <label for="vehicle">Vehicle:</label>
                    <select id="cars" name="cars">
                        <option value="volvo">Audi TT</option>
                        <option value="saab">Mercedes-Benz CLS</option>
                        <option value="fiat">Ford Mustang</option>
                        <option value="audi">Range Rover Vogue</option>
                        <option value="audi">Mercedes-Benz G-class</option>
                        <option value="audi">BMW X6</option>
                    </select>
                </div>
                <div>
                    <label for="from_date">From Date:</label>
                    <input type="date" name="from_date" id="from_date" required>
                </div>
                <div>
                    <label for="to_date">To Date:</label>
                    <input type="date" name="to_date" id="to_date" required>
                </div>
                <div>
                    <input type="submit" value="Add Rent">
                </div>
            </form>
        </section>
    </main>
    <footer id="footer">
        <section id="contact">
            <p id="titles">Contact us</p>
            <p>&#9743 +389 71 234 567</p>
            <p>&#9993 royal@rentacar.com</p>
        </section>
        <section id="links">
            <p id="titles">Links</p>
            <a href="homepage.php" id="link">Home</a>
            <a href="vehicles.php" id="link">Vehicles</a>
        </section>
        <section>
            <a href="#" class="fa fa-facebook"></a>
            <a href="#" class="fa fa-instagram"></a>
            <a href="#" class="fa fa-twitter"></a>
            <p id="design">Designed and created by Petar Risteski &copy;</p>
        </section>
    </footer>
</body>
</html>