document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('.view-button').forEach(function(button) {
        // Remove any existing event listeners to prevent duplicates
        button.replaceWith(button.cloneNode(true));
        button = document.querySelector(`.view-button[data-app-id="${button.getAttribute('data-app-id')}"]`);

        button.addEventListener('click', function(event) {
            event.stopPropagation(); // Prevent the click event from propagating to the document
            const appId = this.getAttribute('data-app-id');
            const dropdown = document.getElementById(`dropdown-${appId}`);
            fetch(`/integrations/${appId}`)
                .then(response => response.json())
                .then(data => {
                    dropdown.innerHTML = ''; // Clear previous content
                    data.forEach(integration => {
                        const labelItem = document.createElement('div');
                        labelItem.textContent = `${integration.label}`;
                        labelItem.setAttribute('data-integration-id', integration.id);
                        labelItem.classList.add('label-item');
                        dropdown.appendChild(labelItem);
                    });
                    console.log('Fetched integrations:', data);
                    dropdown.classList.add('show'); // Show the dropdown
                })
                .catch(error => console.error('Error fetching integrations:', error));
        });
    });

    // Use event delegation to handle clicks on label-item elements
    document.addEventListener('click', function(event) {
        if (event.target.classList.contains('label-item')) {
            console.log(`Integration ID: ${event.target.getAttribute('data-integration-id')}`);
        }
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