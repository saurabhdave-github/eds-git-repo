"""
EDS report: a one-call, human readable view of the baseline and exposure.
"""

__virtualname__ = "eds_report"


def __virtual__():
    return __virtualname__


def exposure():
    """
    Compare listening TCP ports with the ports allowed by the eds_network pillar.

    CLI Example:

        salt '*' eds_report.exposure
    """
    allowed = set(__pillar__.get("eds_network", {}).get("allowed_ports", []))
    listening = __salt__["eds_audit.listening_ports"]()
    return {
        "listening": listening,
        "allowed": sorted(allowed),
        "unexpected": [p for p in listening if p not in allowed],
    }


def posture():
    """
    Summarise protected-file drift and unexpected listeners for this minion.

    CLI Example:

        salt '*' eds_report.posture
    """
    baseline = __salt__["eds_baseline.summary"]()
    exposed = exposure()
    healthy = baseline["drifted"] == 0 and not exposed["unexpected"]
    return {
        "minion": __grains__.get("id"),
        "baseline": baseline,
        "unexpected_ports": exposed["unexpected"],
        "healthy": healthy,
    }
