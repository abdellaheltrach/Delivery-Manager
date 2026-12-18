<?php
 require "db.php";

$message = "";
$messageType = "";
$order_reference = "";
$description = "";
$amount = "";
$delivery_date = date("Y-m-d");  
$status = "pending";
$courier_id = "";


if ($_SERVER['REQUEST_METHOD']==='POST') {
    $order_reference = trim($_POST["order_reference"]);
    $description     = trim($_POST["description"]);
    $amount          = $_POST["amount"];
    $delivery_date   = $_POST["delivery_date"];
    $status          = $_POST["status"];
    $courier_id      = $_POST["courier_id"];



    if ($order_reference == "" || $description == "" || $amount == "" || $delivery_date == "" || $courier_id == "") {
        $message = "Please fill in all the fields.";
        $messageType = "error";
    } elseif (!is_numeric($amount) || $amount <= 0) {
        $message = "The amount must be greater than 0.";
        $messageType = "error";
    } elseif ($status != "pending" && $status != "delivered") {
        $message = "Invalid status.";
        $messageType = "error";
    } else {
        try {
            $slq="INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
                    VALUES (:order_reference, :description, :amount, :status, :delivery_date, :courier_id)";

                    $prased_sql= $db->prepare($slq);
                    $prased_sql->execute([
                                        ":order_reference" => $order_reference,
                ":description"     => $description,
                ":amount"          => $amount,
                ":status"          => $status,
                ":delivery_date"   => $delivery_date,
                ":courier_id"      => $courier_id
                ]);


            $message = "Delivery " . $order_reference . " saved successfully!";
            $messageType = "success";
 
            $order_reference = "";
            $description = "";
            $amount = "";
            $delivery_date = date("Y-m-d");
            $status = "pending";
            $courier_id = "";



        } catch (PDOException $e) {
            $message = "Error: the delivery was not saved.";
            $messageType = "error";
            }
    }





}






 //read couriers from db
$couriers = $db->query("SELECT id, name, vehicle_type FROM couriers ORDER BY name")->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New delivery</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-gradient-to-br from-indigo-50 via-white to-sky-50 px-4 py-10">

    <div class="mx-auto max-w-2xl">

        <!-- Header -->
        <div class="mb-8 text-center">
            <div class="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-2xl bg-indigo-600 text-white shadow-lg">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
                </svg>
            </div>
            <h1 class="text-3xl font-bold text-slate-800">New delivery</h1>
            <p class="mt-1 text-slate-500">Fill in the form to register a delivery.</p>
        </div>

        <!-- Card -->
        <div class="rounded-2xl bg-white p-6 shadow-xl ring-1 ring-slate-100 sm:p-8">

            <!-- message  -->
            <?php if ($message != "") { ?>
                <div class="mb-6 rounded-lg border-l-4 p-4 text-sm font-medium
                    <?php echo $messageType == "success"
                        ? "border-green-500 bg-green-50 text-green-800"
                        : "border-red-500 bg-red-50 text-red-800"; ?>">
                    <?php echo htmlspecialchars($message); ?>
                </div>
            <?php } ?>


            <form method="POST" action="index.php" class="space-y-5">

                <!-- Order reference -->
                <div>
                    <label for="order_reference" class="mb-1.5 block text-sm font-semibold text-slate-700">Order reference</label>
                    <input type="text" id="order_reference" name="order_reference" maxlength="50"
                            placeholder="CMD-2026-0032" required
                            class="w-full rounded-lg border border-slate-300 bg-white px-2 py-2.5 text-slate-800 placeholder-slate-400 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200"
                            value="<?php echo $order_reference; ?>">
                </div>

                <!-- Description -->
                <div>
                    <label for="description" class="mb-1.5 block text-sm font-semibold text-slate-700">Description</label>
                    <textarea id="description" name="description" rows="3"
          placeholder="What is in the order?" required
          class="w-full rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-slate-800 placeholder-slate-400 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200">
          <?php echo htmlspecialchars($description); ?>
        </textarea>
                </div>

                <!-- Amount + Date -->
                <div class="grid grid-cols-1 gap-5 sm:grid-cols-2">
                    <div>
                        <label for="amount" class="mb-1.5 block text-sm font-semibold text-slate-700">Amount (DH)</label>
                        <input type="number" id="amount" name="amount" step="0.01" min="0.01"
                               placeholder="0.00" required
                               class="w-full rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-slate-800 placeholder-slate-400 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200"
                               value="<?php echo htmlspecialchars($amount); ?>">
                    </div>
                    <div>
                        <label for="delivery_date" class="mb-1.5 block text-sm font-semibold text-slate-700">Delivery date</label>
                        <input type="date" id="delivery_date" name="delivery_date" required
                               class="w-full rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-slate-800 placeholder-slate-400 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200"
                               value="<?php echo htmlspecialchars($delivery_date); ?>">
                    </div>
                </div>

                <!-- Status + Courier -->
                <div class="grid grid-cols-1 gap-5 sm:grid-cols-2">
                    <div>
                        <label for="status" class="mb-1.5 block text-sm font-semibold text-slate-700">Status</label>
                        <select id="status" name="status"
                                class="w-full rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-slate-800 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200">
                            <option value="pending" <?php if ($status == "pending") echo "selected"; ?>>Pending</option>
                            <option value="delivered" <?php if ($status == "delivered") echo "selected"; ?>>Delivered</option>
                        </select>
                    </div>
                    <div>
                        <label for="courier_id" class="mb-1.5 block text-sm font-semibold text-slate-700">Courier</label>
                        <select id="courier_id" name="courier_id" required
                                class="w-full rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-slate-800 focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-200">
                            <option value="">-- Choose a courier --</option>
                            


                            <?php foreach($couriers as $courier) {?>
                            <option value="<?php echo  $courier['id']?>">
                                <?php echo $courier['name']?>(<?php echo $courier["vehicle_type"]; ?>)
                            </option>


                            <?php } ?>
                        </select>
                    </div>
                </div>

                <!-- Button -->
                <button type="submit"
                        class="w-full rounded-lg bg-indigo-600 px-4 py-3 font-semibold text-white shadow-md transition hover:bg-indigo-700 focus:outline-none focus:ring-4 focus:ring-indigo-200">
                    Save the delivery
                </button>
            </form>
        </div>

        <p class="mt-6 text-center text-sm text-slate-400">Delivery Service &middot; delivery_service database</p>
    </div>

</body>
</html>