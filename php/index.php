
<?php
require_once "db.php";
$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $reference = trim($_POST["order_reference"] ?? "");
    $description = trim($_POST["description"] ?? "");
    $amount = $_POST["amount"] ?? "";
    $date = $_POST["delivery_date"] ?? "";
    $status = $_POST["status"] ?? "";
    $courier = $_POST["courier_id"] ?? "";
    if (
        $reference == "" ||
        $description == "" ||
        !is_numeric($amount) ||
        $amount <= 0 ||
        $date == "" ||
        !in_array($status, ["pending", "delivered"]) ||
        !ctype_digit((string)$courier)
    ) {
        $message = "Veuillez remplir correctement le formulaire.";
    } else {
        $sql = "INSERT INTO deliveries
        (order_reference, description, amount, delivery_date, status, courier_id)
        VALUES (?, ?, ?, ?, ?, ?)";
        $stmt = $conn->prepare($sql);
        $stmt->execute([
            $reference,
            $description,
            $amount,
            $date,
            $status,
            $courier
        ]);
        $message = "Livraison ajoutée avec succès !";
    }
}
$sql = "SELECT id, name FROM couriers ORDER BY name ASC";
$stmt = $conn->query($sql);
$couriers = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delivery Manager</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Delivery Manager</h1>
        <p>Ajouter une nouvelle livraison</p>
        <?php if ($message != "") { ?>
            <div class="message">
                <?= htmlspecialchars($message) ?>
            </div>
        <?php } ?>
        <form method="POST">
            <label>Référence de commande</label>
            <input
                type="text"
                name="order_reference"
                placeholder="Ex: CMD032"
                required
            >
            <label>Description</label>

            <textarea
                name="description"
                placeholder="Description de la commande"
                required
            ></textarea>

            <label>Montant (DH)</label>
            <input
                type="number"
                name="amount"
                step="0.01"
                min="0.01"
                required
            >

            <label>Date de livraison</label>

            <input
                type="date"
                name="delivery_date"
                required
            >

            <label>Statut</label>

            <select name="status" required>

                <option value="pending">Pending</option>

               <option value="delivered">Delivered</option>

            </select>
            <label>Livreur</label>
            <select name="courier_id" required>
                <option value="">Choisir un livreur</option>
                <?php foreach ($couriers as $courier) { ?>
                    <option value="<?= $courier["id"] ?>">
                        <?= htmlspecialchars($courier["name"]) ?>
                    </option>
                <?php } ?>
            </select>
            <button type="submit">
                Ajouter la livraison
            </button>
        </form>
    </div>
</body>
</html>
