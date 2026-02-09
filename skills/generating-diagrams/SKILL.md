---
name: generating-diagrams
description: Generates technical diagrams in Draw.io XML format. Creates architecture diagrams, flowcharts, sequence diagrams, ERDs, and more. Outputs editable .drawio files. Triggers include "make a diagram", "draw a flowchart", "visualize this architecture", "create an ERD", "diagram this system", "draw this process", or /generating-diagrams.
---

# Draw.io Diagram Generator Skill

Automatically generate professional technical diagrams in Draw.io (diagrams.net) XML format from text descriptions.

## When to Use This Skill

- Creating system architecture diagrams
- Visualizing data flows and processes
- Documenting APIs and integrations
- Creating flowcharts for decision logic
- Generating sequence diagrams for interactions
- Illustrating database schemas
- Mapping network topologies
- Documenting deployment architectures
- Creating component relationship diagrams
- Visualizing state machines

## Supported Diagram Types

### 1. Architecture Diagrams
- System architecture (microservices, monoliths, etc.)
- Cloud architecture (AWS, Azure, GCP)
- Component diagrams
- Deployment diagrams
- Infrastructure diagrams

### 2. Flow Diagrams
- Process flowcharts
- Decision trees
- Business process flows
- User journey maps
- Data flow diagrams (DFD)

### 3. Interaction Diagrams
- Sequence diagrams
- Communication diagrams
- Collaboration diagrams
- Timing diagrams

### 4. Data Diagrams
- Entity-relationship diagrams (ERD)
- Database schemas
- Data model diagrams
- Class diagrams

### 5. Network Diagrams
- Network topology
- Infrastructure layout
- Service mesh
- API gateway architecture

## Usage

```bash
# Basic usage with description
drawio-diagrams "Create a microservices architecture with API gateway, auth service, and user service"

# Specify diagram type
drawio-diagrams --type architecture "System with frontend, backend, and database"
drawio-diagrams --type flowchart "User registration process with email verification"
drawio-diagrams --type sequence "Login flow between client, API, and database"
drawio-diagrams --type erd "User management database schema"

# Specify output file
drawio-diagrams --output system-architecture.drawio "Description here"

# Generate multiple related diagrams
drawio-diagrams --multi "E-commerce platform with checkout, payment, and inventory"
```

## Diagram Generation Process

### Step 1: Parse Description

**Analyze the input to identify:**
- Diagram type (architecture, flowchart, sequence, etc.)
- Components/entities (services, actors, nodes, etc.)
- Relationships (connections, flows, dependencies)
- Groupings (containers, swimlanes, layers)
- Data flows (arrows, messages, events)
- Annotations (labels, notes, conditions)

### Step 2: Choose Layout Strategy

**Based on diagram type:**

**Architecture Diagrams:**
- Layered (top-down: frontend → backend → data)
- Distributed (cloud resources spread across regions)
- Hierarchical (parent-child relationships)

**Flowcharts:**
- Vertical flow (top to bottom)
- Horizontal flow (left to right)
- Mixed flow (based on decision points)

**Sequence Diagrams:**
- Horizontal actors at top
- Vertical timeline
- Messages flow horizontally

**ERD Diagrams:**
- Grid layout for entities
- Relationship lines between tables
- Attributes listed within entities

### Step 3: Generate Draw.io XML

**Draw.io XML Structure:**

```xml
<mxfile host="app.diagrams.net">
  <diagram name="Diagram Name">
    <mxGraphModel>
      <root>
        <!-- Background layer -->
        <mxCell id="0"/>
        <mxCell id="1" parent="0"/>

        <!-- Components/Shapes -->
        <mxCell id="2" value="Component Name" style="rounded=1;whiteSpace=wrap;html=1;" vertex="1" parent="1">
          <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
        </mxCell>

        <!-- Connections -->
        <mxCell id="3" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;" edge="1" parent="1" source="2" target="4">
          <mxGeometry relative="1" as="geometry"/>
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```

### Step 4: Apply Styling

**Component Styles by Type:**

**Services/Components:**
```
rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;
```

**Databases:**
```
shape=cylinder3;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;
```

**Actors/Users:**
```
shape=umlActor;verticalLabelPosition=bottom;verticalAlign=top;html=1;
```

**Cloud Services:**
```
ellipse;shape=cloud;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;
```

**Containers/Groups:**
```
swimlane;fontStyle=1;align=center;verticalAlign=top;childLayout=stackLayout;
```

**Decision Points:**
```
rhombus;whiteSpace=wrap;html=1;fillColor=#ffe6cc;strokeColor=#d79b00;
```

**Arrows/Flows:**
```
edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;
```

### Step 5: Auto-Layout

**Calculate positions:**
- Grid-based layout (150x100 pixel spacing)
- Hierarchical positioning (parent-child)
- Force-directed for complex relationships
- Swimlane organization for processes

**Positioning algorithm:**
```
Base spacing: 150px horizontal, 100px vertical
Component size: 120x60 (standard), 160x80 (large), 80x40 (small)
Margin: 50px from edges
Container padding: 20px
```

## Example Outputs

### Example 1: Microservices Architecture

**Input:**
```
Create a microservices architecture with:
- API Gateway
- Auth Service
- User Service
- Product Service
- Order Service
- PostgreSQL database
- Redis cache
- Message queue (RabbitMQ)
```

**Generated Structure:**
```
Layer 1 (Top): API Gateway
Layer 2 (Services): Auth, User, Product, Order (horizontal)
Layer 3 (Data): PostgreSQL, Redis, RabbitMQ
Arrows: Gateway → Services → Data stores
```

### Example 2: User Registration Flow

**Input:**
```
Create a flowchart for user registration:
1. User enters email and password
2. Check if email exists
3. If exists, show error
4. If new, create account
5. Send verification email
6. User clicks verification link
7. Account activated
```

**Generated Structure:**
```
Start → Input form → Email exists? → [Yes] Error / [No] Create account
→ Send email → User clicks link → Activate → End
```

### Example 3: Login Sequence Diagram

**Input:**
```
Create a sequence diagram for login:
- Client sends credentials
- API validates with Auth service
- Auth service checks database
- Returns JWT token
- Client stores token
```

**Generated Structure:**
```
Actors: Client | API | Auth Service | Database
Client → API: POST /login
API → Auth Service: validate(credentials)
Auth Service → Database: SELECT user WHERE email
Database → Auth Service: user data
Auth Service → API: JWT token
API → Client: 200 OK + token
```

## Draw.io XML Templates

### Template: Basic Rectangle Component

```xml
<mxCell id="{id}" value="{label}"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;"
  vertex="1" parent="1">
  <mxGeometry x="{x}" y="{y}" width="120" height="60" as="geometry"/>
</mxCell>
```

### Template: Database Cylinder

```xml
<mxCell id="{id}" value="{label}"
  style="shape=cylinder3;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;boundedLbl=1;backgroundOutline=1;"
  vertex="1" parent="1">
  <mxGeometry x="{x}" y="{y}" width="100" height="80" as="geometry"/>
</mxCell>
```

### Template: Arrow/Edge

```xml
<mxCell id="{id}" value="{label}"
  style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;"
  edge="1" parent="1" source="{sourceId}" target="{targetId}">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### Template: Container/Swimlane

```xml
<mxCell id="{id}" value="{label}"
  style="swimlane;fontStyle=1;align=center;verticalAlign=top;childLayout=stackLayout;horizontal=1;startSize=26;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=1;marginBottom=0;fillColor=#f5f5f5;strokeColor=#666666;"
  vertex="1" parent="1">
  <mxGeometry x="{x}" y="{y}" width="{width}" height="{height}" as="geometry"/>
</mxCell>
```

### Template: Decision Diamond

```xml
<mxCell id="{id}" value="{label}"
  style="rhombus;whiteSpace=wrap;html=1;fillColor=#ffe6cc;strokeColor=#d79b00;"
  vertex="1" parent="1">
  <mxGeometry x="{x}" y="{y}" width="100" height="80" as="geometry"/>
</mxCell>
```

### Template: Actor

```xml
<mxCell id="{id}" value="{label}"
  style="shape=umlActor;verticalLabelPosition=bottom;verticalAlign=top;html=1;outlineConnect=0;"
  vertex="1" parent="1">
  <mxGeometry x="{x}" y="{y}" width="30" height="60" as="geometry"/>
</mxCell>
```

## Color Schemes

### Default Palette

**Frontend/UI:**
- Fill: `#dae8fc` (light blue)
- Stroke: `#6c8ebf` (dark blue)

**Backend/Services:**
- Fill: `#d5e8d4` (light green)
- Stroke: `#82b366` (dark green)

**Databases:**
- Fill: `#f8cecc` (light red)
- Stroke: `#b85450` (dark red)

**Cache/Queue:**
- Fill: `#fff2cc` (light yellow)
- Stroke: `#d6b656` (dark yellow)

**External Services:**
- Fill: `#e1d5e7` (light purple)
- Stroke: `#9673a6` (dark purple)

**Containers/Groups:**
- Fill: `#f5f5f5` (light gray)
- Stroke: `#666666` (dark gray)

### AWS Architecture Colors

**Compute:** `#FF9900` (orange)
**Storage:** `#3F8624` (green)
**Database:** `#3334B9` (blue)
**Networking:** `#8C4FFF` (purple)
**Security:** `#DD344C` (red)

## Output Format

### Single Diagram

```
Output: system-architecture.drawio
Format: Draw.io XML
Size: Optimized based on component count
Editable: Yes, open in Draw.io desktop or diagrams.net
```

### Multi-Diagram File

```
Output: system-diagrams.drawio
Contains:
  - Tab 1: High-level architecture
  - Tab 2: Data flow diagram
  - Tab 3: Deployment view
  - Tab 4: Component details
```

## Usage Examples

### Example 1: Microservices E-commerce

```bash
drawio-diagrams --type architecture --output ecommerce.drawio \
  "E-commerce platform with:
   - React frontend
   - API Gateway (Kong)
   - Product catalog service (Node.js)
   - Cart service (Node.js)
   - Order service (Python)
   - Payment service (Python)
   - User service (Go)
   - PostgreSQL for products and orders
   - Redis for cart sessions
   - RabbitMQ for async processing
   - S3 for images"
```

### Example 2: User Onboarding Flow

```bash
drawio-diagrams --type flowchart --output onboarding.drawio \
  "User onboarding process:
   1. User signs up with email
   2. Email verification sent
   3. User clicks verification link
   4. Profile setup form
   5. User enters name, bio, avatar
   6. Save profile
   7. Redirect to dashboard"
```

### Example 3: Authentication Flow

```bash
drawio-diagrams --type sequence --output auth-flow.drawio \
  "OAuth 2.0 login flow:
   - User clicks 'Login with Google'
   - App redirects to Google OAuth
   - User approves permissions
   - Google returns auth code
   - App exchanges code for token
   - App validates token with Google
   - App creates session
   - User logged in"
```

### Example 4: Database Schema

```bash
drawio-diagrams --type erd --output database-schema.drawio \
  "User management database:

   Users table:
   - id (PK)
   - email (unique)
   - password_hash
   - created_at

   Profiles table:
   - id (PK)
   - user_id (FK to Users)
   - name
   - bio
   - avatar_url

   Sessions table:
   - id (PK)
   - user_id (FK to Users)
   - token
   - expires_at"
```

## Advanced Features

### 1. Auto-Grouping

Automatically group related components:
```
Backend Services → Container
  - Auth Service
  - User Service
  - Product Service

Data Layer → Container
  - PostgreSQL
  - Redis
  - MongoDB
```

### 2. Layer Detection

Automatically organize into layers:
```
Presentation → Frontend components
Application → Backend services
Data → Databases and caches
Infrastructure → Cloud resources
```

### 3. Smart Arrows

Automatically determine arrow types:
- Solid arrows: Direct calls/requests
- Dashed arrows: Async messages/events
- Bidirectional: Two-way communication
- Labeled: HTTP methods, message types

### 4. Icon Integration

Use standard icons for:
- AWS services (from AWS icon set)
- Azure services
- Google Cloud services
- Kubernetes resources
- Docker containers
- Common technologies (React, Node.js, PostgreSQL, etc.)

### 5. Multi-Page Diagrams

Generate multiple related diagrams:
- Page 1: High-level overview
- Page 2: Component details
- Page 3: Data flow
- Page 4: Deployment architecture

## Best Practices

### 1. Component Naming
- Use clear, descriptive names
- Follow naming conventions (PascalCase for services)
- Include technology in parentheses: "Auth Service (Node.js)"

### 2. Grouping
- Group related components in containers
- Use swimlanes for process flows
- Layer architecture diagrams (top to bottom)

### 3. Arrow Labels
- Label arrows with protocols: "HTTP", "gRPC", "WebSocket"
- Include HTTP methods: "POST /login", "GET /users"
- Show data formats: "JSON", "Protocol Buffers"

### 4. Color Coding
- Consistent colors for component types
- Use color to indicate layers or responsibility
- Highlight critical paths in distinct color

### 5. Diagram Size
- Keep diagrams focused (5-15 components ideal)
- Split large systems into multiple diagrams
- Use drill-down approach (overview → details)

## Integration with Other Tools

### Export Formats

Draw.io can export to:
- PNG (raster image)
- SVG (vector image)
- PDF (documentation)
- HTML (interactive)
- XML (source format)

### Version Control

```bash
# Commit .drawio files to git
git add *.drawio
git commit -m "Add system architecture diagrams"

# Use git diff for changes (XML format)
git diff system-architecture.drawio
```

### Documentation Integration

```markdown
# System Architecture

![Architecture Diagram](./diagrams/architecture.drawio.png)

[Edit diagram](./diagrams/architecture.drawio)
```

### CI/CD Integration

```yaml
# .github/workflows/diagrams.yml
name: Export Diagrams

on:
  push:
    paths:
      - '**.drawio'

jobs:
  export:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Export diagrams to PNG
        uses: rlespinasse/drawio-export-action@v2
        with:
          format: png
          output: docs/images/
```

## Troubleshooting

### Diagram Too Large
- Split into multiple diagrams
- Use container grouping to collapse details
- Create drill-down diagrams (overview → details)

### Components Overlapping
- Increase spacing between components
- Use auto-layout algorithms
- Manually adjust positions in Draw.io

### Arrow Routing Issues
- Use orthogonal edge style (90-degree angles)
- Manually adjust waypoints in Draw.io
- Reduce component density

### Colors Not Showing
- Verify hex color codes in style attribute
- Check fillColor and strokeColor are both set
- Ensure colors are web-safe hex values

## Output Verification

After generation:

1. **Validate XML**
   ```bash
   xmllint --noout system-architecture.drawio
   ```

2. **Open in Draw.io**
   - Desktop app: File → Open
   - Web: https://app.diagrams.net → Open Existing Diagram

3. **Check Rendering**
   - All components visible
   - Arrows properly connected
   - Labels readable
   - Colors applied correctly

4. **Test Editability**
   - Components can be moved
   - Arrows can be rerouted
   - Properties can be edited
   - New elements can be added

## Related Skills

- `docs-extractor` - Extract architecture from documentation
- `memory` - Store diagram patterns in Knowledge Base
- `skill-creator` - Extend this skill with custom diagram types

## Skill Metadata

**Category:** Visualization
**Estimated Time:** 1-2 minutes per diagram
**Prerequisites:** None (generates standard Draw.io XML)
**Output:** .drawio files (editable in Draw.io)
**Automation Level:** Fully automated diagram generation