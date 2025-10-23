// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/// @title ControlStructures - Demonstrates control structures, custom errors, and conditional logic
/// @author 
/// @notice Example contract showcasing control flow with fizz-buzz logic and time-based responses
contract ControlStructures {
    // ------------------------------------------------------------------------
    // Custom Errors
    // ------------------------------------------------------------------------
    error AfterHours(uint256 time);
    error AtLunch();

    // ------------------------------------------------------------------------
    // Public Pure Functions
    // ------------------------------------------------------------------------

    /// @notice Returns a FizzBuzz-style response based on divisibility
    /// @param number The input number to evaluate
    /// @return response A string response ("Fizz", "Buzz", "FizzBuzz", or "Splat")
    function fizzBuzz(uint256 number) public pure returns (string memory response) {
        if (number % 15 == 0) {
            return "FizzBuzz"; // Divisible by both 3 and 5
        } else if (number % 3 == 0) {
            return "Fizz"; // Divisible by 3
        } else if (number % 5 == 0) {
            return "Buzz"; // Divisible by 5
        } else {
            return "Splat"; // None of the above
        }
    }

    /// @notice Provides a greeting or reverts based on a given time of day
    /// @param time The current time in 24-hour format (e.g., 1300 = 1:00 PM)
    /// @return result A string representing the time period ("Morning!", "Afternoon!", "Evening!")
    /// @dev Reverts with a custom error if the time is outside business hours or during lunch
    function doNotDisturb(uint256 time) public pure returns (string memory result) {
        // Ensure the input time is valid (less than 2400)
        require(time < 2400, "Invalid time format");

        if (time > 2200 || time < 800) {
            revert AfterHours(time); // After 10 PM or before 8 AM
        } else if (time >= 1200 && time <= 1299) {
            revert AtLunch(); // Between 12:00 PM and 12:59 PM
        } else if (time >= 800 && time <= 1199) {
            return "Morning!";
        } else if (time >= 1300 && time <= 1799) {
            return "Afternoon!";
        } else if (time >= 1800 && time <= 2200) {
            return "Evening!";
        }

        // Fallback (should never be reached)
        revert("Unhandled time range");
    }
}
