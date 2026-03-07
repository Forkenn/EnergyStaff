"""Create superuser account

Revision ID: f363dfd187ff
Revises: 2af7b033bec6
Create Date: 2026-03-06 18:48:43.668934

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa

from sqlalchemy.orm.session import Session

from src.config import ADMIN_NAME, ADMIN_EMAIL, ADMIN_PASSWORD
from src.auth.manager import get_password_helper
from src.users.models import User


# revision identifiers, used by Alembic.
revision: str = 'f363dfd187ff'
down_revision: Union[str, None] = '2af7b033bec6'
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    session = Session(bind=op.get_bind())
    session.execute(
        sa.insert(User)
        .values(
            name=ADMIN_NAME,
            surname=ADMIN_NAME,
            email=ADMIN_EMAIL,
            hashed_password=get_password_helper().hash(ADMIN_PASSWORD),
            is_superuser=True,
            is_verified=True
        )
    )
    session.commit()



def downgrade() -> None:
    """Downgrade schema."""
    session = Session(bind=op.get_bind())
    session.execute(sa.delete(User).filter_by(email=ADMIN_EMAIL))
    session.commit()
