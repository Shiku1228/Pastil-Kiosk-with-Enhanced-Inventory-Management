<?php
require_once 'DATABASE/Database.php';

try {
    $db = Database::getInstance();
    $conn = $db->getConnection();
    
    echo "<h2>Recent Orders in orderhistory table:</h2>";
    $stmt = $conn->prepare("SELECT * FROM orderhistory ORDER BY Timestamps DESC LIMIT 10");
    $stmt->execute();
    $result = $stmt->get_result();
    
    if ($result->num_rows > 0) {
        echo "<table border='1'>";
        echo "<tr><th>HistoryID</th><th>OrderID</th><th>Status</th><th>Timestamp</th><th>Total</th></tr>";
        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row['HistoryID'] . "</td>";
            echo "<td>" . $row['OrderID'] . "</td>";
            echo "<td>" . $row['orderStatus'] . "</td>";
            echo "<td>" . $row['Timestamps'] . "</td>";
            echo "<td>" . $row['totalPrice'] . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "No orders found in orderhistory table.";
    }
    
    echo "<h2>Recent Orders in orders table:</h2>";
    $stmt2 = $conn->prepare("SELECT * FROM orders ORDER BY orderTime DESC LIMIT 10");
    $stmt2->execute();
    $result2 = $stmt2->get_result();
    
    if ($result2->num_rows > 0) {
        echo "<table border='1'>";
        echo "<tr><th>OrderID</th><th>StaffID</th><th>Status</th><th>OrderTime</th><th>Total</th></tr>";
        while ($row = $result2->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row['OrderID'] . "</td>";
            echo "<td>" . $row['staffID'] . "</td>";
            echo "<td>" . $row['status'] . "</td>";
            echo "<td>" . $row['orderTime'] . "</td>";
            echo "<td>" . $row['totalPrice'] . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "No orders found in orders table.";
    }
    
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
?>
