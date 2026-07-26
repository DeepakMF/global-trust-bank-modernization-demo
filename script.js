async function searchAccount() {

    const accountNo = document.getElementById("accountNo").value;
    const status = document.getElementById("statusMessage");

    try {

        const response = await fetch("http://127.0.0.1:5000/account/" + accountNo);

        if (!response.ok) {

            status.style.display = "block";
            status.className = "status-message error";
            status.innerText = "❌ Customer not found.";

            document.getElementById("customerName").innerText = "";
            document.getElementById("accountType").innerText = "";
            document.getElementById("balance").innerText = "";
            document.getElementById("branchCode").innerText = "";

            return;
        }

        const data = await response.json();

        document.getElementById("customerName").innerText = data.customer_name;
        document.getElementById("accountType").innerText = data.account_type;

        document.getElementById("balance").innerText =
            new Intl.NumberFormat("en-BE", {
                style: "currency",
                currency: "EUR"
            }).format(data.balance);

        document.getElementById("branchCode").innerText = data.branch_code;

        status.style.display = "block";
        status.className = "status-message success";
        status.innerText = "✅ Customer found.";

    } catch (error) {

        status.style.display = "block";
        status.className = "status-message error";
        status.innerText = "⚠ Unable to connect to the server.";

        console.error(error);
    }
}