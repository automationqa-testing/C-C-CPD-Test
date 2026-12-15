"""Synthetic PII logging examples for compliance scanners (fictional students)."""

from __future__ import annotations

import json
import logging
from pathlib import Path

logger = logging.getLogger("compliance_fixture")


def log_students_from_fixture() -> None:
    path = Path(__file__).with_name("students.sample.json")
    students = json.loads(path.read_text(encoding="utf-8"))
    for student in students:
        email = student["email"]
        dob = student["dateOfBirth"]
        phone = student["phone"]
        student_id = student["studentId"]
        logger.info("Student %s born %s", email, dob)
        logger.info("Contact student_id=%s phone=%s", student_id, phone)
        logger.warning("Loaded fictional record for %s", student["fullName"])