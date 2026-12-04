import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App";
import "./css/fonts.css";
import "./css/tokens.css";
import "./index.css";
import getAppName from "./qpcommon/getAppName";
import { followHostTheme } from "./qpcommon/embed";

// Before the first render, so an embedded chat opens in the host's theme.
followHostTheme();

ReactDOM.createRoot(document.getElementById("root")!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
);

document.title = getAppName();
