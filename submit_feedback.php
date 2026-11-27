<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize input
    $name = htmlspecialchars(trim($_POST["name"]));
    $email = htmlspecialchars(trim($_POST["email"]));
    $product = htmlspecialchars(trim($_POST["product"]));
    $rating = (int) $_POST["rating"];
    $comments = htmlspecialchars(trim($_POST["comments"]));

    // Connect to MySQL
    $conn = new mysqli("localhost", "root", "bhoomika@2023", "YOUR_DB");

    if ($conn->connect_error) {
        die("❌ Connection failed: " . $conn->connect_error);
    }

    // Insert into feedback table
    $stmt = $conn->prepare("INSERT INTO feedback (name, email, product, rating, comments) VALUES (?, ?, ?, ?, ?)");
    $stmt->bind_param("sssis", $name, $email, $product, $rating, $comments);

    if ($stmt->execute()) {
        echo "<h3 style='color:green;text-align:center;'>✅ Feedback submitted successfully!</h3>";
    } else {
        echo "<h3 style='color:red;text-align:center;'>❌ Error submitting feedback: " . $stmt->error . "</h3>";
    }

    $stmt->close();
    $conn->close();
} else {
    echo "<h3 style='text-align:center;'>Invalid request method.</h3>";
}
?>
