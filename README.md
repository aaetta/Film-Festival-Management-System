# 🎬 Film Festival Management System

This is a Ruby on Rails application that has been built in order to be able to manage films and directors for a film festival event. That offers a very user-friendly dashboard interface for the easy browsing, filtering, and reviewing of your data.

## Features

- View and manage a list of films with runtime and release year
- View and filter directors by nationality and experience level (first-time or returning)
- Interactive filtering using JavaScript
- Clean and responsive UI with basic styling
- Navigation between film and director dashboards

## Technologies Used

- Ruby on Rails
- HTML
- JavaScript (Vanilla)
- CSS (Inline + minimal custom styles)
- SQLite3 (default Rails DB)

---
# 📘 Challenges and Solutions – Film Festival Management System

The paper describes the significant design and technical challenges encountered during the construction of the Film Festival Management System and their corresponding solutions.

---

## 1. Problem: Filter Not Working Until Page Refresh

**Description:**  
The nationality and status filters on the Directors Dashboard were unresponsive until the page was manually refreshed.

**Solution:**  
Wrapped all JavaScript logic inside `DOMContentLoaded` to ensure all DOM elements are available when the script runs.

```javascript
document.addEventListener("DOMContentLoaded", function() {
  // JS filtering logic
});
```

**Outcome:**  
Filters now work immediately when the user navigates to the page.

---

## 2. Problem: Case Sensitivity in Filtering

**Description:**  
Filtering failed when nationality values in the dropdown did not exactly match the table text (e.g., "india" vs "India").

**Solution:**  
Used `.toLowerCase()` on both filter values and row values to ensure uniform comparison.

```javascript
const rowNat = row.children[1].textContent.toLowerCase().trim();
const okNat = natVal === "" || rowNat === natVal;
```

**Outcome:**  
Filtering is now consistent regardless of capitalization.

---

## 3. Problem: Cluttered Dashboard Buttons on Homepage

**Description:**  
Navigation buttons to the Films and Directors dashboards appeared too close together and lacked visual clarity.

**Solution:**  
Added vertical spacing (`margin-top: 10px`) and uniform padding via inline styles.

```html
<div style="margin-top: 10px;">
  <a href="/directors" style="padding: 10px 20px;">...</a>
</div>
```

**Outcome:**  
Navigation is clearer and more accessible.

---

## 4. Problem: No Feedback When Filters Yield No Results

**Description:**  
When filters resulted in no matching directors, the table simply appeared empty, which could confuse users.

**Solution:**  
Appended a `<tr>` with a "No results" message to the table body when no rows matched the filter.

```javascript
if (!hasResults) {
  tbody.appendChild(noResultsMessage);
}
```

**Outcome:**  
Users now receive helpful feedback when no records match.

---

## 5. Problem: Hardcoded Filter Options Could Become Outdated

**Description:**  
Hardcoding nationality and status options in the HTML lead to inconsistencies if database values change.

**Solution:**  
Dynamically rendered nationality options from `@nationalities` in the controller to keep UI in sync with data.

**Outcome:**  
Filters are now data-driven and automatically update as the dataset evolves.

---
