console.log("Static website loaded successfully!");

document.addEventListener('DOMContentLoaded', function() {
    // Simple interactive element
    const headings = document.querySelectorAll('h1, h2');
    headings.forEach(heading => {
        heading.addEventListener('click', () => {
            console.log(`You clicked on: ${heading.textContent}`);
        });
    });
});
