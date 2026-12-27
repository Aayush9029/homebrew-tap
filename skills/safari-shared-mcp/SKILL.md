---
name: safari-shared-mcp
description: Share Safari on macOS across local MCP clients, connect another agent, and diagnose session or tab issues.
---

# Shared Safari MCP

Use this tool with trusted clients on the same Mac. They share signed-in websites and browser storage. Separate tabs keep page actions organized. Use separate macOS users when accounts need to stay isolated.

## Setup

Use Safari 27 or later and [enable remote automation and external agents](https://developer.apple.com/documentation/safari-developer-tools/connecting-an-ai-agent-to-safari). Install and register the service once per macOS user.

```sh
brew install aayush9029/tap/safari-shared-mcp
safari-shared-mcp install
safari-shared-mcp status
```

Register `safari-shared` as a stdio MCP server. Run the absolute path printed by `command -v safari-shared-mcp` with no arguments. Remove any direct Safari MCP registration that could start a competing driver. Restart the client to reload its tools.

## Use

1. Use a fresh tab for your work. Check the account before taking actions on a signed-in site.
2. If the user asks to continue an existing tab, call `list_tabs` and `switch_tab` with its handle. Leave any tab in use by another agent alone.
3. When a call times out, check whether the action completed before trying again. A repeated click or form submission can duplicate the action.
4. Close only the tabs you created. Leave shared accounts signed in.

## Troubleshooting

Use `safari-shared-mcp status` for routine checks. Use `safari-shared-mcp status --tabs` for handles and any titles or URLs that Safari supplies. Keep that output local. An idle service starts when a client connects. Check the registered command and Safari settings before considering a restart. Replacing or uninstalling the service ends the shared session for everyone using it.

## Named profiles

The normal session deletes its sign-ins when nobody uses it. Only when a later day needs the same sign-in, use the `profiles` tool: `list`, then `open` with a `name`, or `create` with a `name` and a `reason`. An open profile keeps other agents out of Safari, so use `close` as soon as you finish. Use `delete` when the task ends for good. Session cookies are not kept, so some sites ask for the sign-in again.
