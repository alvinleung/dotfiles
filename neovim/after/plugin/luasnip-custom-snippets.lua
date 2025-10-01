local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmt
local rep = require("luasnip.extras").rep

local function setup_react_ts_snippets()
  ls.add_snippets("typescriptreact", {
    s("tsrafce", fmt([[
      import React from "react";

      interface {}Props {{
        {}
      }}

      const {}: React.FC<{}Props> = ({}) => {{
        return (
          <div>
            {}
          </div>
        );
      }};

      export default {};
    ]], {
      i(1), i(2), rep(1), rep(1), i(3), i(4), rep(1)
    })),

    s("tsrfce", fmt([[
      import React from "react";

      const {}: React.FC = () => {{
        return (
          <div>
            {}
          </div>
        );
      }};

      export default {};
    ]], {
      i(1), i(2), rep(1)
    })),

    s("tsrfc", fmt([[
      import React from "react";

      function {}() {{
        return (
          <div>
            {}
          </div>
        );
      }}

      export default {};
    ]], {
      i(1), i(2), rep(1)
    })),

    s("tsrafc", fmt([[
      import React from "react";

      const {} = () => {{
        return (
          <div>
            {}
          </div>
        );
      }};

      export default {};
    ]], {
      i(1), i(2), rep(1)
    })),

    s("useState", fmt("const [{}, set{}] = useState<{}>({});", {
      i(1, "state"),
      f(function(args)
        local name = args[1][1] or ""
        return name:gsub("^%l", string.upper)
      end, { 1 }),
      i(2, "Type"),
      i(3, "initialValue")
    })),

    s("useEffect", fmt([[
      useEffect(() => {{
        {}
      }}, [{}]);
    ]], {
      i(1, "// effect"),
      i(2, "")
    })),

    s("useRef", fmt("const {}Ref = useRef<{}>(null);", {
      i(1, "input"),
      i(2, "HTMLInputElement")
    })),

    s("useCallback", fmt([[
      const {} = useCallback(() => {{
        {}
      }}, [{}]);
    ]], {
      i(1, "callback"), i(2), i(3)
    })),

    s("useMemo", fmt("const {} = useMemo(() => ({}), [{}]);", {
      i(1, "memoizedValue"), i(2, "value"), i(3)
    })),

    s("log", fmt("console.log({});", {
      i(1, "value")
    })),

    s("af", fmt("const {} = ({}) => {{\n  {}\n}};", {
      i(1, "fnName"), i(2), i(3)
    })),

    s("imr", t("import React from \"react\";")),

    s("props", fmt([[
      interface {}Props {{
        {}
      }}
    ]], {
      i(1, "Component"), i(2)
    })),
  })
end

setup_react_ts_snippets()

local function html_tag_snippets(tags)
  local snippets = {}
  for _, tag in ipairs(tags) do
    table.insert(snippets, s(
      tag,
      fmt("<{}>{}</{}>", {
        t(tag), i(1), t(tag)
      })
    ))
  end
  return snippets
end

local html_snippets = vim.list_extend(
  html_tag_snippets({
    "head", "body", "header", "footer", "main", "section", "article", "aside", "nav", "div",
    "h1", "h2", "h3", "h4", "h5", "h6", "p", "span", "strong", "em", "small", "mark", "abbr",
    "time", "br", "hr", "blockquote", "pre", "code",
    "img", "picture", "source", "video", "audio", "iframe", "embed", "object",
    "ul", "ol", "li", "dl", "dt", "dd",
    "table", "thead", "tbody", "tfoot", "tr", "th", "td", "caption", "col", "colgroup",
    "form", "input", "textarea", "select", "option", "label", "button", "fieldset",
    "legend", "datalist", "optgroup",
    "noscript", "style", "link", "meta", "title", "base",
    "details", "summary", "dialog", "menu", "menuitem", "slot", "template",
  }),
  {
    s("html", fmt([[
    <!DOCTYPE html>
    <html lang=\"en\">
      <head>
        <meta charset=\"UTF-8\" />
        <title>{}</title>
      </head>
      <body>
        {}
      </body>
    </html>
  ]], {
      i(1, "Document"), i(2, "<!-- content -->")
    })),

    s("script", fmt("<script src=\"{}\"></script>", {
      i(1)
    })),

    s("a", fmt("<a href=\"{}\">{}</a>", {
      i(1), i(2)
    }))
  }
)

ls.add_snippets("typescriptreact", html_snippets)

local tailwind_nexjs_snippets = {
  s("motion", fmt("<motion.{} {}>{}</motion.{}>", {
    i(1, "div"), i(2, ""), i(3, ""), rep(1)
  })),

  s("Link", fmt("<Link href={{{}}}/>", {
    i(1)
  })),

  s("Image", fmt("<Image src={{{}}} alt={{{}}} />", {
    i(1), i(2)
  })),

  s("flex-col", fmt("<div className=\"flex flex-col{}\">{}</div>", {
    i(1), i(2)
  })),

  s("flex-row", fmt("<div className=\"flex flex-row{}\">{}</div>", {
    i(1), i(2)
  })),

  s("cn", fmt([[cn("{}")]], {
    i(1, "your-classes"),
  })),
}

ls.add_snippets("typescriptreact", tailwind_nexjs_snippets)

local ts_snippets = {
  s("func", fmt([[
      function {}({}): {} {{
        {}
      }}
    ]], {
    i(1), i(2), i(3, "void"), i(4)
  })),

  s("interface", fmt([[
      interface {} {{
        {}
      }}
    ]], {
    i(1), i(2)
  })),

  s("class", fmt([[
      class {} {{
        constructor({}) {{
          {}
        }}
      }}
    ]], {
    i(1), i(2), i(3)
  }))
}

ls.add_snippets("typescriptreact", ts_snippets)
ls.add_snippets("typescript", ts_snippets)
