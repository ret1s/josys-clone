document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('.view-button').forEach(function(button) {
        button.addEventListener('click', function(event) {
            event.stopPropagation(); // Prevent the click event from propagating to the document
            const appId = this.getAttribute('data-app-id');
            const dropdown = document.getElementById(`dropdown-${appId}`);
            fetch(`/api/integrations/${appId}`)
                .then(response => response.json())
                .then(data => {
                    dropdown.innerHTML = ''; // Clear previous content
                    data.forEach(integration => {
                        const integrationItem = document.createElement('div');
                        integrationItem.textContent = `ID: ${integration.id}, Label: ${integration.label}`;
                        dropdown.appendChild(integrationItem);
                    });
                    dropdown.classList.add('show'); // Show the dropdown
                })
                .catch(error => console.error('Error fetching integrations:', error));
        });
    });

    // Stop propagation on the dropdown itself
    document.querySelectorAll('.dropdown-content').forEach(function(dropdown) {
        dropdown.addEventListener('click', function(event) {
            event.stopPropagation();
        });
    });

    // Add event listener to close dropdown when clicking outside
    document.addEventListener('click', function(event) {
        document.querySelectorAll('.dropdown-content').forEach(function(dropdown) {
            if (!dropdown.contains(event.target)) {
                dropdown.classList.remove('show');
            }
        });
    });
});