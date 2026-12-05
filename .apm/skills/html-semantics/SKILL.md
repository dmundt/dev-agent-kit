---
name: html-semantics
description: Review HTML for semantic structure, forms, native controls, accessibility, fragments, and progressive enhancement.
---
Establish the purpose of each changed interactive or structural element.

Check headings/landmarks, native element choice, links versus buttons, form labels/control names, tables/lists, keyboard usability, unnecessary ARIA, invalid nesting, and unnecessary scripting dependencies.

For server-rendered fragments, determine the insertion target and review semantics in the resulting document, including duplicate IDs, heading/landmark effects, focus continuity, and accessible names after replacement.

Prefer native HTML semantics over custom reimplementations. Report only concrete defects.
