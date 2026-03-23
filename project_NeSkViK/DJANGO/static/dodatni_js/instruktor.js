/*Autor:Vanja Milanović 0339/2022*/
document.addEventListener("DOMContentLoaded", function() {
      const tableBody = document.getElementById("casovi-body");
      const tableRows = Array.from(tableBody.querySelectorAll("tr"));
      let currentPage = 1;
      const rowsPerPage = 5;
      let sortedRows = [...tableRows];
      let sortOrder = {};
        function parseDateDDMMYYYY(dateStr) {
          const parts = dateStr.split("-");
          if (parts.length !== 3) return new Date("Invalid");
          const [day, month, year] = parts.map(Number);
          return new Date(year, month - 1, day);
        }
      function renderTable(page = 1) {
        tableBody.innerHTML = "";
        const start = (page - 1) * rowsPerPage;
        const end = start + rowsPerPage;
        sortedRows.slice(start, end).forEach(row => tableBody.appendChild(row));
        renderPagination();
      }

      function renderPagination() {
        const paginationDiv = document.getElementById("pagination_cas");
        paginationDiv.innerHTML = "";
        const totalPages = Math.ceil(sortedRows.length / rowsPerPage);
        for (let i = 1; i <= totalPages; i++) {
          const btn = document.createElement("button");
          btn.textContent = i;
          btn.className = "page-btn";
          if (i === currentPage) btn.disabled = true;
          btn.addEventListener("click", () => {
            currentPage = i;
            renderTable(currentPage);
          });
          paginationDiv.appendChild(btn);
        }
      }

          function updateHeaderArrows(sortedIndex, asc) {
          const headers = document.querySelectorAll("#casovi-table th.heads");
          headers.forEach((th, i) => {
            th.classList.remove("asc", "desc");
            if (i === sortedIndex) {
              th.classList.add(asc ? "asc" : "desc");
            }
          });
        }

          function sortTable(columnIndex, type = "string") {
          const asc = !sortOrder[columnIndex];
          sortOrder[columnIndex] = asc;

          sortedRows.sort((a, b) => {
            let aText = a.children[columnIndex].textContent.trim();
            let bText = b.children[columnIndex].textContent.trim();

            if (type === "int") {
              aText = parseInt(aText) || 0;
              bText = parseInt(bText) || 0;
            } else if (type === "float") {
              aText = parseFloat(aText) || 0;
              bText = parseFloat(bText) || 0;
            } else if (type === "date") {
              aText = parseDateDDMMYYYY(aText);
              bText = parseDateDDMMYYYY(bText);
            }

            if (aText < bText) return asc ? -1 : 1;
            if (aText > bText) return asc ? 1 : -1;
            return 0;
          });

        updateHeaderArrows(columnIndex, asc);
        renderTable(currentPage);
      }

        document.querySelectorAll("#casovi-table th.heads").forEach((th, index) => {
          let type = "string";
          const col = th.dataset.column;
          if (["cena", "prijavljeno"].includes(col)) type = "int";
          if (["datum"].includes(col)) type = "date";
          if (["vremepocetka", "vremekraja"].includes(col)) return;
          th.addEventListener("click", () => sortTable(index, type));
        });

      renderTable(currentPage);
      const dodajBtn = document.querySelector(".button-dodaj");
      const divform = document.getElementById("divform");
      const form = document.getElementById("termin-form");
      const step1Div = document.getElementById("formpt1");
      const step2Div = document.getElementById("formpt2");
      const step1Btn = document.getElementById("step1Btn");
      const step2Btn = document.getElementById("step2Btn");
      const successMsgDiv = document.getElementById("success-message");
      const successMsgText = document.getElementById("success-text");
        tableBody.addEventListener("click", function(event) {
            if (event.target.matches(".button-ukloni")) {
                const btn = event.target;
                const casId = btn.getAttribute("data-id");
                const url = btn.getAttribute("data-url");

                fetch(url, {
                    method: "POST",
                    headers: {
                        "X-Requested-With": "XMLHttpRequest",
                        "X-CSRFToken": document.querySelector("[name=csrfmiddlewaretoken]").value
                    },
                    body: new URLSearchParams({ id: casId })
                })
                .then(r => r.json())
                .then(res => {
                    if(res.success){
                        const rowToRemove = btn.closest("tr");
                        const rowIndex = sortedRows.findIndex(row => row === rowToRemove);
                        if (rowIndex > -1) {
                            sortedRows.splice(rowIndex, 1);
                        }
                        renderTable(currentPage);
                        const successMsgDiv = document.getElementById("success-message");
                        const successMsgText = document.getElementById("success-text");
                        successMsgText.textContent = res.message || "Termin uspešno uklonjen";
                        successMsgDiv.style.display = "block";
                        setTimeout(() => successMsgDiv.style.display = "none", 2000);
                    }
                    else {
                        displayErrorNoForm(res.error);
                    }
                });
            }
        });
    function displayErrorNoForm(error){
      const errorDiv = document.getElementById("error");
      errorDiv.textContent = error;
      errorDiv.style.display = "block";
      errorDiv.scrollIntoView({behavior: "smooth"});
      setTimeout(() => errorDiv.style.display = "none", 2000);
    }
    function displayErrors(errors) {
        const formErrorDiv = document.getElementById("form-error");
        formErrorDiv.style.display = "none";
        formErrorDiv.textContent = "";
        for (const field in errors) {
            if (field !== "__all__") {
                const errorEl = document.getElementById(`error_${field}`);
                if (errorEl) {
                    errorEl.textContent = errors[field][0];
                    errorEl.style.display = "block";
                    setTimeout(() => {errorEl.textContent = "";errorEl.style.display = "none";}, 2000);
                }
            }
        }

        if (errors["__all__"]) {
            formErrorDiv.textContent = errors["__all__"][0];
            formErrorDiv.style.display = "block";
            setTimeout(() => {
                formErrorDiv.style.display = "none";formErrorDiv.textContent = "";}, 2000);
        }
    }

      function toggleStep(step) {
        if(step === 1){
          step1Div.style.display = "block";
          step2Div.style.display = "none";
        } else {
          step1Div.style.display = "none";
          step2Div.style.display = "block";
        }
      }

      dodajBtn.addEventListener("click", () => {
        divform.style.display = "block";
        toggleStep(1);
        divform.scrollIntoView({behavior:"smooth"});
      });

    step1Btn.addEventListener("click", () => {
        const data = new FormData(form);
        data.append("step", "1");
        const url = step1Btn.getAttribute("data-url");
        fetch(url, {
          method: "POST",
          headers: {"X-Requested-With":"XMLHttpRequest"},
          body: data
        })
        .then(r => r.json())
        .then(res => {
          if(res.success){
            toggleStep(2);
          } else {
            displayErrors(res.errors);
          }
        });
    });

      step2Btn.addEventListener("click", () => {
        const data = new FormData(form);
        data.append("step", "2");
        const url = step2Btn.getAttribute("data-url");
        fetch(url, {
          method: "POST",
          headers: {"X-Requested-With":"XMLHttpRequest"},
          body: data
        })
        .then(r => r.json())
        .then(res => {
          if(res.success){
            successMsgText.textContent = res.message || "Termin dodat uspesno!";
            successMsgDiv.style.display = "block";
            divform.style.display = "none";
            setTimeout(()=>location.reload(),2000);
          } else {
            displayErrors(res.errors);
            if(res.errors["__all__"]){
              document.getElementById("error___all__").textContent = res.errors["__all__"][0];
            }
          }
        });
      });

      toggleStep(1);
    });