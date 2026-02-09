# Draw.io Diagrams Skill

Generate professional system diagrams in Draw.io format from text descriptions.

## Quick Start

```bash
# Basic usage
drawio-diagrams "Your system description"

# Specify diagram type
drawio-diagrams --type architecture "Microservices system"
drawio-diagrams --type flowchart "User registration process"
drawio-diagrams --type sequence "API authentication flow"
drawio-diagrams --type erd "Database schema"

# Custom output file
drawio-diagrams --output my-diagram.drawio "Description"
```

## Supported Diagram Types

- **architecture** - System/component architecture
- **flowchart** - Process flows and decision trees
- **sequence** - Interaction sequences
- **erd** - Entity-relationship diagrams
- **network** - Network topology

## Features

✅ Automatic layout and positioning
✅ Smart component detection
✅ Professional styling and colors
✅ Editable in Draw.io
✅ Version control friendly (XML format)
✅ Multi-page diagram support

## Examples

### Microservices Architecture

```bash
drawio-diagrams --type architecture \
  "E-commerce platform with:
   - React frontend
   - API Gateway
   - Product service
   - Order service
   - PostgreSQL database
   - Redis cache"
```

### User Flow

```bash
drawio-diagrams --type flowchart \
  "User registration:
   1. Enter email/password
   2. Validate inputs
   3. Check if user exists
   4. Create account or show error
   5. Send verification email"
```

### Database Schema

```bash
drawio-diagrams --type erd \
  "User management database:
   Users (id, email, password_hash)
   Profiles (id, user_id, name, bio)
   Sessions (id, user_id, token)"
```

## Component Styles

The skill automatically applies appropriate styles:

- **Services**: Blue (#dae8fc)
- **Databases**: Red (#f8cecc)
- **Caches**: Yellow (#fff2cc)
- **Queues**: Purple (#e1d5e7)
- **External**: Gray (#f5f5f5)

## Output

Generated files are standard Draw.io XML format:
- Editable in Draw.io desktop app
- Editable at https://app.diagrams.net
- Can export to PNG, SVG, PDF
- Git-friendly (plain text XML)

## Templates

See `/templates/` for:
- Base template structure
- Component templates
- Arrow/edge templates
- Container templates

## Examples

See `/examples/` for:
- Microservices architecture
- Database schemas
- Flow diagrams
- Sequence diagrams

## Integration

### With Documentation

```markdown
# System Architecture

![Architecture](./diagrams/architecture.drawio.png)

[Edit Diagram](./diagrams/architecture.drawio)
```

### With CI/CD

Use `rlespinasse/drawio-export-action@v2` to auto-export diagrams to images on commit.

## Tips

1. **Keep it Simple**: 5-15 components per diagram
2. **Use Layers**: Split complex systems into multiple diagrams
3. **Be Specific**: Include technology names in parentheses
4. **Label Arrows**: Show HTTP methods, protocols, data formats
5. **Group Related**: Use containers for related components

## Troubleshooting

**Diagram too crowded?**
- Split into multiple diagrams
- Use drill-down approach (overview → details)

**Components overlapping?**
- Increase spacing in description
- Manually adjust in Draw.io after generation

**Wrong diagram type?**
- Explicitly specify with `--type` flag
- Check description clarity

## Related Skills

- `vale-setup` - Lint diagram labels and descriptions
- `docs-extractor` - Extract architecture from docs
- `memory` - Store common diagram patterns