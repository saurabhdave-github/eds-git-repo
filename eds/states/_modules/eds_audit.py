"""
EDS audit helpers: read-only checks used by the eds states.

Nothing here changes the system. Every function only inspects files or
kernel tables and returns plain data.
"""

import os
import stat

__virtualname__ = "eds_audit"

TCP_LISTEN = "0A"


def __virtual__():
    return __virtualname__


def _mode(path):
    return oct(stat.S_IMODE(os.stat(path).st_mode))[2:].zfill(4)


def file_mode(path):
    """
    Return the existence, octal mode and owner of a path.

    CLI Example:

        salt '*' eds_audit.file_mode /etc/ssh/sshd_config
    """
    if not os.path.exists(path):
        return {"path": path, "exists": False, "mode": None, "uid": None, "gid": None}
    info = os.stat(path)
    return {
        "path": path,
        "exists": True,
        "mode": _mode(path),
        "uid": info.st_uid,
        "gid": info.st_gid,
    }


def check_mode(path, expected):
    """
    Compare a path's mode with the expected octal mode (e.g. '0600').

    A file that is missing is reported as not compliant.
    Modes that are stricter than expected (fewer permission bits) are compliant.

    CLI Example:

        salt '*' eds_audit.check_mode /etc/shadow 0640
    """
    info = file_mode(path)
    info["expected"] = str(expected).zfill(4)
    if not info["exists"]:
        info["compliant"] = False
        return info
    allowed = int(info["expected"], 8)
    actual = int(info["mode"], 8)
    info["compliant"] = (actual & ~allowed) == 0
    return info


def world_writable(dirs=None, limit=50):
    """
    List regular files directly inside each directory that anyone can write.

    CLI Example:

        salt '*' eds_audit.world_writable '["/etc", "/usr/local/bin"]'
    """
    found = []
    for directory in dirs or ["/etc"]:
        if not os.path.isdir(directory):
            continue
        for entry in os.scandir(directory):
            if entry.is_symlink() or not entry.is_file(follow_symlinks=False):
                continue
            if entry.stat(follow_symlinks=False).st_mode & stat.S_IWOTH:
                found.append(entry.path)
                if len(found) >= int(limit):
                    return sorted(found)
    return sorted(found)


def listening_ports():
    """
    Return the sorted TCP ports with a listener, read from /proc/net/tcp*.

    CLI Example:

        salt '*' eds_audit.listening_ports
    """
    ports = set()
    for table in ("/proc/net/tcp", "/proc/net/tcp6"):
        try:
            with open(table, encoding="utf-8") as handle:
                next(handle, None)
                for line in handle:
                    fields = line.split()
                    if len(fields) > 3 and fields[3] == TCP_LISTEN:
                        ports.add(int(fields[1].rsplit(":", 1)[1], 16))
        except OSError:
            continue
    return sorted(ports)
