from flask import Flask, render_template
from flask_login import LoginManager, current_user
from models import db, User
from config import config


def create_app(config_name='default'):
    app = Flask(__name__)
    app.config.from_object(config[config_name])

    # Initialize extensions
    db.init_app(app)

    login_manager = LoginManager()
    login_manager.init_app(app)
    login_manager.login_view = 'auth.login'
    login_manager.login_message = 'Please log in to access this page.'
    login_manager.login_message_category = 'warning'

    @login_manager.user_loader
    def load_user(user_id):
        return User.query.get(int(user_id))

    # Make current_user available in all templates
    @app.context_processor
    def inject_globals():
        return {
            'app_name': 'ITUM Medical Centre',
            'current_user': current_user,
        }

    # Register blueprints
    from routes.auth import auth_bp
    app.register_blueprint(auth_bp)

    # Root route redirects to login
    @app.route('/')
    def index():
        if current_user.is_authenticated:
            return render_template('dashboard.html')
        return render_template('login.html')

    # Create tables on startup
    with app.app_context():
        db.create_all()

    return app


if __name__ == '__main__':
    app = create_app('development')
    app.run(debug=True, host='0.0.0.0', port=5000)
