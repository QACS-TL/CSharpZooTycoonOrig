# Agile User Stories for Zoo Tycoon Animal Management System

## 04 Functions – Starter

------------------------------------------------------------------------

## User Story 6: Interactive Animal Addition

**As a** zoo administrator  
**I want to** add new animals through console input  
**So that** I can expand my collection during runtime

### Acceptance Criteria:

- System prompts user with clear format instructions

- User can enter animal details as comma-separated values

- Input follows format: Name,Type,Colour,LimbCount

- Invalid/empty input is handled gracefully (not added to collection)

- Newly added animal appears in subsequent collection printouts

**Priority:** High  
**Story Points:** 3

------------------------------------------------------------------------

## User Story 7: Input Validation and Sanitization

**As a** system user  
**I want** my input to be trimmed and validated  
**So that** accidental whitespace doesn't corrupt animal data

### Acceptance Criteria:

- Leading and trailing whitespace is removed from input

- Null or empty strings are rejected

- Only valid entries are added to the collection

- No error messages are displayed for empty input (silent rejection)

**Priority:** Medium  
**Story Points:** 2

------------------------------------------------------------------------

## User Story 8: Reusable Collection Display

**As a** developer  
**I want** a reusable method to print animal details  
**So that** I can display the collection at multiple points in the
program flow

### Acceptance Criteria:

- PrintDetails method can be called multiple times

- Each call shows current state of the collection

- Output includes formatted header and animal count

- Method accepts List\<string\> parameter for flexibility

**Priority:** Medium  
**Story Points:** 2

------------------------------------------------------------------------

## User Story 9: Before-and-After Collection Comparison

**As a** zoo administrator  
**I want to** see the collection before and after adding animals  
**So that** I can verify my additions were successful

### Acceptance Criteria:

- Initial collection is displayed after creation

- Collection is displayed again after interactive addition

- Count increases reflect successful additions

- User can visually confirm the new animal appears in the list

**Priority:** Medium  
**Story Points:** 2

------------------------------------------------------------------------

## User Story 10: Enhanced Animal Data Variety

**As a** zoo administrator  
**I want** animals with diverse and unusual attributes  
**So that** I can test edge cases in my system

### Acceptance Criteria:

- Collection includes animals with non-standard limb counts (3, 5 limbs)

- Collection includes unusual colors (PURPLE, ORANGE)

- Collection includes generic "Animal" type

- System handles this variety without errors

**Priority:** Low  
**Story Points:** 1

------------------------------------------------------------------------

## Technical Notes

### Key Differences from Previous Version:

- Interactive input capability (AddNewAnimal method)

- Reusable display logic (PrintDetails method)

- Main method now orchestrates workflow

- Input validation with null-checking and trimming

- Multiple display points for verification

- More diverse test data
