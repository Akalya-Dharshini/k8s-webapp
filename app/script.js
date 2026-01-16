function checkStatus() {
  const status = document.getElementById("status");
  status.classList.remove("d-none");
  status.innerHTML = `
    ✅ Application is running successfully <br>
    <strong>Container:</strong> Docker <br>
    <strong>Orchestration:</strong> Kubernetes <br>
    <strong>Service:</strong> NodePort
  `;
}
