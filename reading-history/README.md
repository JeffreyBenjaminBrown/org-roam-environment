# Org-Roam Visit Logger

This Emacs package logs every time you visit an org-roam buffer to a CSV file with millisecond precision timestamps.

## Files

- `main.el` - The main logging functionality
- `test.el` - Test suite to verify functionality
- `test-data/` - Test org files and generated logs

## Usage

1. Load the main.el file in your Emacs configuration:
   ```elisp
   (load-file "/path/to/org-reading-history/main.el")
   ```

2. The default log file is `~/visited-what-when.csv`. To customize:
   ```elisp
   (setq org-roam-visit-log-file "/path/to/your/log.csv")
   ```

3. The CSV format is: `filepath,timestamp`
   ```
   /home/user/notes/note1.org,2025-09-09 14:32:45.123
   /home/user/notes/note2.org,2025-09-09 14:33:12.456
   ```

## Features

- Logs with millisecond precision (`%Y-%m-%d %H:%M:%S.%3N`)
- Only logs actual org-roam buffers (not regular org files)
- Appends to CSV file (no headers)
- Multiple hook options for different logging behaviors

## Testing

Run the test suite:
```bash
cd org-reading-history
emacs --batch -l test.el
```

## Test Results

✓ All tests passed:
- Log file creation works
- CSV format is correct 
- Multiple entries are logged properly
- Timestamps include milliseconds
- File paths are absolute

The test created this sample log:
```
/home/ubuntu/host/org-reading-history/test-data/test-note1.org,2025-09-09 23:34:40.503
/home/ubuntu/host/org-reading-history/test-data/test-note2.org,2025-09-09 23:34:40.510
```

## Hook Options

The package provides different hooks for different use cases:

1. `org-roam-find-file-hook` - Only when opening files via org-roam commands
2. `window-buffer-change-functions` - When switching to org-roam buffers  
3. `buffer-list-update-hook` - Every time you switch to an org-roam buffer (most comprehensive)

Choose the one that fits your logging needs!