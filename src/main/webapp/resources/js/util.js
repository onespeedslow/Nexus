/******************************************************************************
 * Nexus Utility Library
 * ----------------------------------------------------------------------------
 * Project : Nexus
 * File    : util.js
 * Purpose : Reusable JavaScript helper methods.
 ******************************************************************************/

/**
 * Determines whether a value is null or empty.
 *
 * @param value Value to evaluate.
 * @returns {boolean}
 */
function isNullOrEmpty(value) {
    return value == null || value === "";
}

/**
 * Determines whether a value is null, empty, or contains only whitespace.
 *
 * @param value Value to evaluate.
 * @returns {boolean}
 */
function isNullOrWhitespace(value) {
    return value == null || value.trim() === "";
}

/**
 * Determines whether a value is numeric.
 *
 * @param value Value to evaluate.
 * @returns {boolean}
 */
function isNumeric(value) {
    return !isNaN(value) && !isNaN(parseFloat(value));
}

/**
 * Trims leading and trailing whitespace from a value.
 *
 * @param value Value to trim.
 * @returns {string}
 */
function trim(value) {
    return value == null ? "" : value.trim();
}

/**
 * Determines whether a string contains a valid date.
 *
 * @param value Value to evaluate.
 * @returns {boolean}
 */
function isDate(value) {
    return !isNaN(Date.parse(value));
}