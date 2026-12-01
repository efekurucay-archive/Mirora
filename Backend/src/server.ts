import Fastify from "fastify";
import interpretRoute from "./routes/interpret.js";

const app = Fastify({
  logger: {
    level: "info",
    transport:
      process.env.NODE_ENV === "development"
        ? { target: "pino-pretty" }
        : undefined,
  },
  bodyLimit: 50 * 1024,
});

app.register(interpretRoute, { prefix: "/api" });

app.get("/health", async () => ({ status: "ok", ts: Date.now() }));

const port = parseInt(process.env.PORT ?? "3000");
app.listen({ port, host: "0.0.0.0" }, (err) => {
  if (err) {
    app.log.error(err);
    process.exit(1);
  }
});
