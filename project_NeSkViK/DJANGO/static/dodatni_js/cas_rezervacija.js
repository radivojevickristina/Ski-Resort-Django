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
          if (["cena","velicina", "prijavljeno"].includes(col)) type = "int";
          if (["datum"].includes(col)) type = "date";
          if (["vremepocetka", "vremekraja", "opis"].includes(col)) return;
          th.addEventListener("click", () => sortTable(index, type));
        });

      renderTable(currentPage);
      const rezBtns = document.querySelectorAll(".button-rezervacija");
      rezBtns.forEach(btn => {
        btn.addEventListener("click", () => {
          const casId = btn.getAttribute("data-id");
          const rezervisiUrl = btn.getAttribute("data-url");
          fetch(rezervisiUrl, {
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
              const successMsgDiv = document.getElementById("success-message");
              const successMsgText = document.getElementById("success-text");
              btn.closest("tr").remove();
              successMsgText.textContent = "Prijava uspesna!";
              successMsgDiv.style.display = "block";
              setTimeout(() => successMsgDiv.style.display = "none", 2000);
            }
            else {
                const errorDiv = document.getElementById("error");
                errorDiv.textContent = "Prijava neuspesna, vec ste prijavljeni na cas koji se vremenski poklapa sa ovim casom";
                errorDiv.style.display = "block";
                errorDiv.scrollIntoView({behavior: "smooth"});
                setTimeout(() => errorDiv.style.display = "none", 2000);
            }
			});
		});
    });
});