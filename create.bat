@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

:: For each line below, create a txt file named after the line and insert the line as a markdown header
FOR %%p IN (
getting-started-with-modding
required-tools-and-software
setting-up-your-modding-environment
mod-definition
asset-structure
overview-of-game-files
template-files
others-files
asset-directories-and-their-roles
packaging-and-distributing-mods
technical-design
x2-technical-overview
x2-content-manager
terminology
common-terms-in-xenonauts-2-modding
glossary
modding-tutorials
basic-mod-creation
advanced-modding-techniques
scripting-and-logic-mods
creating-new-assets
example-mods
example-template-changes
example-simple-texture-replacements
example-new-unit-additions
example-gameplay-overhauls
example-new-mission
example-new-map
example-new-timeline
example-sound-and-music-mods
example-ui-modifications
ai-behavior-and-modifications
compatibility-and-testing
ensuring-mods-work-together
troubleshooting-common-issues
best-practices-for-mod-testing
community-and-collaboration
finding-the-xenonauts-2-modding-community
collaborating-on-large-mods
seeking-help-and-feedback
tips-and-tricks
streamlining-your-modding-workflow
common-pitfalls-and-their-solutions
resources-and-references
community-driven-resources
external-tools-and-utilities
) DO (
    >"%%p.md" echo # %%p
)

ENDLOCAL