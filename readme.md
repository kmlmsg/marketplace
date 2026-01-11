# Marketplace Architecture

This document describes the high-level architecture of the Marketplace system.  
The Marketplace iOS app is built using **SwiftUI**, follows the **MVVM** pattern, uses a **modular architecture**, and relies on **SwiftData** for data management.

## Components

- **Marketplace (iOS App)**  
  User-facing mobile application.

- **MarketplaceService**  
  Backend service responsible for business logic, APIs, and data orchestration.

- **MarketplaceUtils**  
  Shared utilities and common libraries used by MarketplaceService.

## TODO

I spent around 6 hours on this task and unfortunately I didn't manage to deliver everything that I've planned.

- **Unit tests**  
  I'd like to increase test coverage. Currently, not the entire codebase is covered with Unit Tests.

- **Redownloading issue**  
  I'd like to fix the problem with the list being redownloaded after changing the filters in the Marketplace app.  
  This will improve performance and provide a smoother user experience.

- **Filtering by price and date**  
  I planned to add filtering functionality by price and date. I even partially prepared the logic, but I didn't have enough time to complete it.

- **Model splitting approach**  
  I'd like to rethink the approach of splitting models into **Generic** and **Job**. Currently, it looks a bit over-engineered, but in a real-world project, it could be helpful if ads had more differences based on category.

## AI Usage

During development, I used **Claude** and **GPT** to assist with simple code generation, research, and fixes.  
This helped speed up routine tasks, explore solutions, and improve implementation quality.
