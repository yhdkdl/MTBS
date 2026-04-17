You are a senior ASP.NET Core developer. I have cloned the following repository on my local machine: **https://github.com/aimanecouissi/cinema-booking-web-application**

My goal is to transform this into a **complete, production-ready cinema ticket booking system** by integrating key features from two other repositories and **replacing Stripe with Chapa** (Ethiopia's payment gateway) in test mode.

Here are the two reference repositories. **Do not clone them.** Use them only for reference:

1.  **Theatre Booking System API** (`theatrebooking`): For dynamic, admin-configurable seat layouts. *Reference link: https://www.linkedin.com/posts/hassan-abdlkhalek_aspnet-core-open-source-web-framework-activity-7271532883272478720-16US*
2.  **Syncfusion Ticket Booking** (`Syncfusion`): For the interactive seat map UI. *Reference link: https://ej2.syncfusion.com/aspnetcore/diagram/ticketbooking*

**Primary Base Project:** cinema-booking-web-application`

**Your Task:** Provide me with a detailed, step-by-step development guide that explains how to integrate the dynamic seat selection logic from the reference repositories into my primary project, and also how to replace the existing Stripe payment logic with Chapa (in test mode). The final result must be a fully functional system with the following capabilities.

**Mandatory Features of the Final System:**

1.  **Movie Selection Logic:** Keep the existing movie browsing, searching, and showtime selection from the primary project.
2.  **Dynamic Seat Selection UI:** Replace the simple booking counter with a fully interactive seat map (built with HTML/CSS Grid and Vanilla JavaScript) that:
    *   Dynamically renders a seat grid for the chosen showtime.
    *   Displays seat statuses (available, booked, selected).
    *   Allows users to select/deselect seats.
    *   Shows a real-time booking summary (selected seats, total price).
    *   Includes a "Confirm Booking" button that reserves the selected seats and proceeds to Chapa payment.
3.  **Dynamic Seat Management Backend:** Enhance the data model and business logic to support:
    *   **Screens/Halls:** representing physical auditoriums.
    *   **Seats:** each seat belongs to a `Screen` and has properties like `Row`, `Number`, and `Type` (e.g., 'VIP', 'Standard').
    *   **Seat Layout Configuration:** (Admin functionality) to define rows, columns, and seat types per screen.
    *   **Showtime-Seat Linking:** each `Showtime` linked to a specific `Screen`.
4.  **Concurrency Control:** Implement robust booking logic using **database transactions** to prevent double-booking when multiple users attempt to reserve the same seat simultaneously.
5.  **Chapa Payment Integration (Test Mode):**
    *   Replace Stripe with **Chapa** as the sole payment gateway.
    *   Integrate Chapa's test mode using either the **Chapa.NET** library or direct API calls.
    *   Use a **Chapa test API key** (e.g., `CHASECK_TEST-JY0ePBSclgj9KQJjjbb0vJD2ixpyI2KI`).
    *   Implement the payment flow: On booking confirmation, create a Chapa payment request, redirect the user to Chapa's hosted payment page, handle the callback, and verify the transaction.
    *   Include basic error handling for failed payments.

**What I Expect in Your Response:**

Provide a comprehensive, action-oriented guide broken down into **phases**. For each phase,it should be in separate branch and after successfully finishing that phase we will commit and move to the next phase with new bracnh created  include:

*   **Goal of the Phase:** A clear description of what will be accomplished.
*   **Detailed Steps:** Concrete instructions, including code snippets for Controllers, Views, JavaScript, and Data Models.
*   **Specific Integration Instructions:** Clearly state what to take from the reference repositories and how to adapt it to the primary project.
*   **Database Schema:** Provide Entity Framework Core code or SQL scripts for new tables (`Screens`, `Seats`, `BookingSeats`, etc.).
*   **Chapa Integration Details:** Include setup instructions, the payment controller logic, and the necessary JavaScript for redirecting to Chapa's checkout.
*   **Testing Instructions:** How to test the Chapa integration in test mode, how to simulate concurrent seat selection, and how to verify the entire booking flow.

**Important Notes:**

*   Use the primary project's existing architecture (MVC, Entity Framework, SQL Server).
*   The final system must be a single, cohesive application.
*   Prioritize working code over theoretical explanations.
*   Assume I have basic knowledge of ASP.NET Core MVC and Entity Framework.