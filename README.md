# StudyGenie – AI Study Assistant Agent

An AI-powered study assistant designed to help students understand academic concepts, ask questions, and receive clear, structured explanations using Google's Gemini AI.

## Project Overview

StudyGenie is an AI-based learning assistant developed as part of the **EC-360 Software Engineering – Fall 2026** project.

The application allows students to enter study-related questions and receive explanations generated through an AI-powered backend. The system combines a Flutter frontend with a Python FastAPI backend integrated with Google's Gemini AI.

The project follows the Agile Scrum methodology and is managed through Jira and GitHub across planned development sprints.

## Project Objectives

- Provide students with an interactive AI-powered study assistant.
- Generate understandable explanations for academic questions.
- Develop a user-friendly interface for submitting questions and viewing answers.
- Integrate Google Gemini AI through a backend API.
- Apply software engineering practices, including testing, version control, and Agile project management.
- Maintain traceability between requirements, implementation, and project progress.

## Key Features

- **AI Study Assistance:** Students can submit academic questions and receive AI-generated responses.
- **Structured Explanations:** Responses are designed to provide a short summary followed by step-by-step explanations.
- **Interactive Chat Interface:** Students can enter questions and view responses through the application.
- **Backend API Integration:** The Flutter application communicates with a FastAPI backend.
- **Google Gemini Integration:** Gemini is used to generate AI-powered study responses.
- **Input and Error Handling:** The application is designed to handle empty inputs and API errors.

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Frontend application |
| Dart | Frontend programming language |
| Python | Backend programming language |
| FastAPI | Backend API framework |
| Google Gemini AI | AI-powered response generation |
| Google GenAI SDK | Gemini integration |
| GitHub | Source code management and collaboration |
| Jira | Agile project and sprint management |

## System Architecture

StudyGenie follows a frontend-backend architecture.

1. The student enters a question through the Flutter application.
2. The frontend sends the question to the FastAPI backend.
3. The backend processes the request and communicates with Google Gemini.
4. Gemini generates a study-related response.
5. The backend returns the response to the Flutter application.
6. The application displays the generated explanation to the student.

**Communication flow:**

`Student → Flutter Frontend → FastAPI Backend → Google Gemini AI → FastAPI Backend → Flutter Frontend → Student`

## Repository Structure

The repository contains the frontend and backend components of the project, along with supporting implementation and documentation files.

```text
ai-study-assistant-agent/
│
├── frontend/
│   └── Flutter application files
│
├── backend/
│   ├── FastAPI application files
│   └── prompts/
│
├── README.md
└── .gitignore
```

*Note: This is a high-level representation. Refer to the actual repository folders for the complete file structure.*

## Project Setup and Execution

### Prerequisites

- Flutter SDK
- Dart SDK
- Python 3
- pip package manager
- Google Gemini API key

### Backend Setup

1. Open the project repository.
2. Navigate to the backend directory.
3. Install the dependencies listed in the backend requirements file.
4. Configure the Gemini API key through the local environment configuration.
5. Start the FastAPI application using its configured entry point.

The backend exposes the `/chat` endpoint for communication with the frontend.

### Frontend Setup

1. Navigate to the Flutter frontend directory.
2. Install the required Flutter dependencies using:

```bash
flutter pub get
```

3. Run the application using:

```bash
flutter run
```

*Use the actual backend entry point and local configuration provided in the repository.*

### API Configuration and Security

- A valid Google Gemini API key is required for AI response generation.
- API credentials should be stored in local environment configuration.
- Never upload API keys, tokens, passwords, or other sensitive credentials to GitHub.
- Keep environment files excluded through `.gitignore`.

## Agile Development and Sprint Progress

StudyGenie is being developed using the Agile Scrum methodology. The project uses Jira for backlog management, sprint planning, task allocation, and progress tracking.

### Sprint 0 – Project Initialization

- Project idea selection and scope definition.
- Team formation and Scrum role allocation.
- Jira project and GitHub repository setup.
- Initial technology selection.
- Initial Google AI platform connection planning.

### Sprint 1 – Foundation and Gemini API Connection

**Sprint Duration:** 12 October 2026 – 23 October 2026

**Sprint Goal:** Deliver the first working increment with a structured repository, Google Gemini API connection, and a basic interface for submitting study questions and receiving explanations.

Sprint 1 focused on:

- Repository structure and development setup.
- Google Gemini API integration.
- Basic study question submission.
- AI-generated structured explanations.
- Initial Flutter chat interface.
- Prompt versioning and testing preparation.

**Sprint 1 Summary:**

| Metric | Result |
|---|---:|
| Stories committed | 6 |
| Story points committed | 24 |
| Stories completed | 5 |
| Story points completed | 21 |
| Velocity | 21 |
| Carried-over story | SCRUM-8 (3 points, In Review) |

### Sprint 2 – Further Development

Planned sprint for implementing additional features and improving the application. Actual completed work and results will be documented following sprint execution.

### Sprint 3 – Further Development and Integration

Planned sprint for continued development, integration, and improvement of the AI study assistant. Actual completed work will be documented following sprint execution.

### Sprint 4 – Finalization

Planned sprint for final improvements, testing, documentation, and preparation of the completed application.

*Sprint 2, Sprint 3, and Sprint 4 progress will be updated according to actual Jira records and merged GitHub contributions.*

## Testing and Quality Assurance

Testing activities are intended to evaluate the application's functionality, backend communication, and AI response quality.

Important testing areas include:

- Valid study question submission.
- Empty-input validation.
- Frontend and backend integration.
- Successful Gemini API communication.
- API failure and timeout handling.
- AI response structure and readability.
- Prompt testing and response consistency.
- Handling uncertain or potentially incorrect AI-generated information.

Actual test results and evidence should be documented as testing is completed.

## Project Management

The team uses:

- **Jira:** Product backlog, user stories, story points, sprint planning, task assignments, burndown charts, and velocity tracking.
- **GitHub:** Source code management, commit history, version control, and individual contribution tracking.
- **Agile Scrum:** Two-week development iterations and Scrum role rotation.

### Project Links

- **GitHub Repository:** https://github.com/fatimasohail-ce/ai-study-assistant-agent
- **Jira Project:** https://cepg4roup.atlassian.net/jira/software/projects/SCRUM/boards/1

## Team Members

| Member | Sprint 1 Role |
|---|---|
| Fatima Sohail | Scrum Master and Developer |
| Hamza Tariq | Product Owner and Developer |
| Fatima Atiq | Developer and Sprint Tracking |

Scrum roles are planned to rotate after each sprint according to the team's role rotation plan.

## Future Improvements

Potential improvements include:

- Further enhancement of AI-generated study explanations.
- Improved user interface and user experience.
- More comprehensive prompt testing.
- Better handling of uncertain AI responses.
- Additional study assistance capabilities.
- Improved application reliability and performance.

## Conclusion

StudyGenie aims to make academic learning more accessible through an interactive AI-powered study assistant. By integrating Flutter, FastAPI, and Google Gemini AI, the project combines modern application development with AI-based learning support.

The project also demonstrates the practical application of Agile Scrum, collaborative development, version control, and software engineering documentation.

---

**Course:** EC-360 Software Engineering – Fall 2026  
**Project:** StudyGenie – AI Study Assistant Agent  
**Repository:** [GitHub – StudyGenie](https://github.com/fatimasohail-ce/ai-study-assistant-agent)

