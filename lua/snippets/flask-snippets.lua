local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node

if not ls.snippets then
    ls.snippets = {}
end

ls.add_snippets("python", {
    s("flaskapp", {
        t({
            "from flask import Flask",
            "",
            "# Application Factory",
            "def create_app(config_name=None):",
            "    \"\"\"",
            "    Application factory function for creating a Flask app instance.",
            "    ",
            "    Args:",
            "        config_name (str): The configuration name to use (e.g., 'development', 'production').",
            "",
            "    Returns:",
            "        app (Flask): The Flask app instance.",
            "    \"\"\"",
            "    app = Flask(__name__)",
            "",
            "    # Load configurations (if any)",
            "    if config_name:",
            "        app.config.from_object(f'config.{config_name.capitalize()}Config')",
            "",
            "    # Initialize extensions (e.g., database, login manager)",
            "    # db.init_app(app)",
            "    # login_manager.init_app(app)",
            "",
            "    # Register blueprints (if any)",
            "    # from .blueprints.example import example_blueprint",
            "    # app.register_blueprint(example_blueprint)",
            "",
            "    # Register routes directly in this file or by importing modules",
            "    @app.route('/')",
            "    def index():",
            "        return \"Hello, World!\"",
            "",
            "    return app",
            "",
            "# Main function to run the app",
            "if __name__ == \"__main__\":",
            "    # Create the app instance with a specific configuration (if needed)",
            "    app = create_app('development')",
            "",
            "    # Run the Flask application",
            "    app.run(host='0.0.0.0', port=5000, debug=True)",
        }),
    }),
})

