<?php
session_start();
require_once 'DATABASE/Database.php';

try {
    $db = Database::getInstance();
    $conn = $db->getConnection();
    
    echo "<h2>Testing fetchOrders functionality</h2>";
    
    // First, check what columns exist in orderhistory table
    echo "<h3>OrderHistory table structure:</h3>";
    $result = $conn->query("DESCRIBE orderhistory");
    if ($result) {
        echo "<table border='1'>";
        echo "<tr><th>Field</th><th>Type</th><th>Null</th><th>Key</th><th>Default</th><th>Extra</th></tr>";
        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row['Field'] . "</td>";
            echo "<td>" . $row['Type'] . "</td>";
            echo "<td>" . $row['Null'] . "</td>";
            echo "<td>" . $row['Key'] . "</td>";
            echo "<td>" . $row['Default'] . "</td>";
            echo "<td>" . $row['Extra'] . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    }
    
    // Check if there are any orders in orderhistory
    echo "<h3>Orders in orderhistory table:</h3>";
    $result2 = $conn->query("SELECT * FROM orderhistory LIMIT 5");
    if ($result2 && $result2->num_rows > 0) {
        echo "<table border='1'>";
        $first = true;
        while ($row = $result2->fetch_assoc()) {
            if ($first) {
                echo "<tr>";
                foreach (array_keys($row) as $key) {
                    echo "<th>$key</th>";
                }
                echo "</tr>";
                $first = false;
            }
            echo "<tr>";
            foreach ($row as $value) {
                echo "<td>" . htmlspecialchars($value) . "</td>";
            }
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "No orders found in orderhistory table.";
    }
    
    // Test the actual query
    echo "<h3>Testing fetchOrders query:</h3>";
    $stmt = $conn->prepare("
        SELECT h.*, s.firstName, s.lastName 
        FROM orderhistory h
        LEFT JOIN orders o ON h.OrderID = o.OrderID
        LEFT JOIN staff s ON o.staffID = s.staffID
        WHERE h.orderStatus = 'pending'
        ORDER BY h.Timestamps ASC
    ");
    
    if ($stmt) {
        $stmt->execute();
        $result3 = $stmt->get_result();
        echo "Query successful. Found " . $result3->num_rows . " pending orders.<br>";
        
        if ($result3->num_rows > 0) {
            echo "<table border='1'>";
            $first = true;
            while ($row = $result3->fetch_assoc()) {
                if ($first) {
                    echo "<tr>";
                    foreach (array_keys($row) as $key) {
                        echo "<th>$key</th>";
                    }
                    echo "</tr>";
                    $first = false;
                }
                echo "<tr>";
                foreach ($row as $value) {
                    echo "<td>" . htmlspecialchars($value) . "</td>";
                }
                echo "</tr>";
            }
            echo "</table>";
        }
    } else {
        echo "Query failed: " . $conn->error;
    }
    
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
?>
