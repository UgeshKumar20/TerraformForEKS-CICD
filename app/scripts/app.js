document.getElementById('fetchData').addEventListener('click', async () => {
  const output = document.getElementById('output');
  output.textContent = 'Fetching data from backend...';

  try {
    // Example API call — this would be one of your microservices behind ALB Ingress
    const response = await fetch('/api/hello');
    const data = await response.json();
    output.textContent = JSON.stringify(data, null, 2);
  } catch (error) {
    output.textContent = `Error: ${error.message}`;
  }
});
