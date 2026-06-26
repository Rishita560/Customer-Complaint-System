document.addEventListener("DOMContentLoaded", function () {

    const ctx = document.getElementById("ticketChart");

    if (!ctx) {
        return;
    }

    new Chart(ctx, {
        type: "pie",
        data: {
            labels: ["Open","In Progress","Resolved"],
            datasets: [{
                data: [openCount, progressCount, resolvedCount],
                backgroundColor: [
                    "#e74c3c",
                    "#f39c12",
                    "#2ecc71"
                ]
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            animation: false,
            plugins: {
                legend: {
                    position: "bottom"
                }
            }
        }
    });

});