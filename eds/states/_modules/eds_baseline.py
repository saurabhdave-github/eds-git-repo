"""
EDS baseline: evaluate the eds_baseline pillar against this minion.

The pillar lists protected files and their maximum allowed modes.
This module only reports; it never changes permissions.
"""

__virtualname__ = "eds_baseline"


def __virtual__():
    return __virtualname__


def _entries():
    return __pillar__.get("eds_baseline", {}).get("protected_files", [])


def audit():
    """
    Check every protected file from pillar and return one record per file.

    CLI Example:

        salt '*' eds_baseline.audit
    """
    return [
        __salt__["eds_audit.check_mode"](entry["path"], entry["mode"])
        for entry in _entries()
    ]


def drift():
    """
    Return only the protected files that exist and are looser than allowed.

    CLI Example:

        salt '*' eds_baseline.drift
    """
    return [r for r in audit() if r["exists"] and not r["compliant"]]


def summary():
    """
    Return counts of compliant, drifted and missing protected files.

    CLI Example:

        salt '*' eds_baseline.summary
    """
    records = audit()
    return {
        "total": len(records),
        "compliant": sum(1 for r in records if r["compliant"]),
        "drifted": sum(1 for r in records if r["exists"] and not r["compliant"]),
        "missing": sum(1 for r in records if not r["exists"]),
    }
