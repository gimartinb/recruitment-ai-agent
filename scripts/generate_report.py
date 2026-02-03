#!/usr/bin/env python3

################################################################################
# RECRUITMENT AI AGENT - REPORT GENERATION SCRIPT
# Generates HTML report from junit.xml results
# Usage: python3 scripts/generate_report.py
# Exit code: 0 on success, 1 on failure
################################################################################

import os
import sys
import json
import xml.etree.ElementTree as ET
from datetime import datetime
from pathlib import Path

def get_project_root():
    """Get project root from script location"""
    script_dir = os.path.dirname(os.path.abspath(__file__))
    return os.path.dirname(script_dir)

def parse_junit_xml(junit_file):
    """Parse JUnit XML file"""
    if not os.path.exists(junit_file):
        return None
    
    tree = ET.parse(junit_file)
    root = tree.getroot()
    
    tests = int(root.get('tests', 0))
    failures = int(root.get('failures', 0))
    passed = tests - failures
    
    return {
        'tests': tests,
        'passed': passed,
        'failed': failures,
        'pass_rate': int((passed / tests * 100) if tests > 0 else 0),
        'timestamp': datetime.now().isoformat()
    }

def generate_html_report(results, output_file):
    """Generate HTML report"""
    html = f"""<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recruitment AI Agent - Test Report</title>
    <style>
        * {{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }}
        
        body {{
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }}
        
        .container {{
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }}
        
        .header {{
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            text-align: center;
        }}
        
        .header h1 {{
            font-size: 2.5em;
            margin-bottom: 10px;
        }}
        
        .header p {{
            font-size: 1.1em;
            opacity: 0.9;
        }}
        
        .content {{
            padding: 40px;
        }}
        
        .summary {{
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }}
        
        .summary-card {{
            background: #f5f7fa;
            border-left: 4px solid #667eea;
            padding: 20px;
            border-radius: 4px;
        }}
        
        .summary-card.success {{
            border-left-color: #10b981;
        }}
        
        .summary-card.error {{
            border-left-color: #ef4444;
        }}
        
        .summary-card h3 {{
            color: #666;
            font-size: 0.9em;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }}
        
        .summary-card .value {{
            font-size: 2em;
            font-weight: bold;
            color: #333;
        }}
        
        .stats {{
            background: #f5f7fa;
            padding: 20px;
            border-radius: 4px;
            margin-bottom: 40px;
        }}
        
        .stat-row {{
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #e5e7eb;
        }}
        
        .stat-row:last-child {{
            border-bottom: none;
        }}
        
        .stat-label {{
            color: #666;
            font-weight: 500;
        }}
        
        .stat-value {{
            color: #333;
            font-weight: bold;
        }}
        
        .progress-bar {{
            background: #e5e7eb;
            height: 8px;
            border-radius: 4px;
            overflow: hidden;
            margin: 10px 0;
        }}
        
        .progress-fill {{
            background: linear-gradient(90deg, #10b981, #06b6d4);
            height: 100%;
            transition: width 0.3s ease;
        }}
        
        .footer {{
            background: #f9fafb;
            padding: 20px;
            text-align: center;
            color: #666;
            font-size: 0.9em;
        }}
        
        .footer a {{
            color: #667eea;
            text-decoration: none;
        }}
        
        .footer a:hover {{
            text-decoration: underline;
        }}
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🧪 Test Report</h1>
            <p>Recruitment AI Agent v9.0</p>
        </div>
        
        <div class="content">
            <div class="summary">
                <div class="summary-card success">
                    <h3>Total Tests</h3>
                    <div class="value">{results['tests']}</div>
                </div>
                <div class="summary-card success">
                    <h3>Passed</h3>
                    <div class="value">{results['passed']}</div>
                </div>
                <div class="summary-card {'error' if results['failed'] > 0 else 'success'}">
                    <h3>Failed</h3>
                    <div class="value">{results['failed']}</div>
                </div>
                <div class="summary-card success">
                    <h3>Pass Rate</h3>
                    <div class="value">{results['pass_rate']}%</div>
                </div>
            </div>
            
            <div class="stats">
                <div class="stat-row">
                    <span class="stat-label">Test Execution Date</span>
                    <span class="stat-value">{results['timestamp']}</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Total Tests Run</span>
                    <span class="stat-value">{results['tests']}</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Passed Tests</span>
                    <span class="stat-value" style="color: #10b981;">{results['passed']}</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Failed Tests</span>
                    <span class="stat-value" style="color: {'#ef4444' if results['failed'] > 0 else '#10b981'};">{results['failed']}</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Pass Rate</span>
                    <span class="stat-value">{results['pass_rate']}%</span>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: {results['pass_rate']}%"></div>
                </div>
            </div>
            
            <div class="stats">
                <h3 style="margin-bottom: 15px;">ℹ️ Details</h3>
                <div class="stat-row">
                    <span class="stat-label">Test Suite</span>
                    <span class="stat-value">Regression Suite</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Version</span>
                    <span class="stat-value">9.0.0</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Status</span>
                    <span class="stat-value" style="color: {'#ef4444' if results['failed'] > 0 else '#10b981'};font-weight: bold;">
                        {'✅ PASSED' if results['failed'] == 0 else '❌ FAILED'}
                    </span>
                </div>
            </div>
        </div>
        
        <div class="footer">
            <p>Generated on {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}</p>
            <p>For more information, visit <a href="#">project documentation</a></p>
        </div>
    </div>
</body>
</html>
"""
    
    with open(output_file, 'w') as f:
        f.write(html)

def main():
    """Main function"""
    try:
        project_root = get_project_root()
        junit_file = os.path.join(project_root, "artifacts", "results", "junit.xml")
        report_dir = os.path.join(project_root, "artifacts", "report")
        report_file = os.path.join(report_dir, "index.html")
        
        # Create report directory
        os.makedirs(report_dir, exist_ok=True)
        
        print("=" * 50)
        print("Generating Test Report")
        print("=" * 50)
        print(f"Project Root: {project_root}")
        print(f"Input: {junit_file}")
        print(f"Output: {report_file}")
        print("")
        
        # Parse JUnit XML
        results = parse_junit_xml(junit_file)
        if not results:
            print("❌ junit.xml not found")
            print("Run tests first: bash scripts/run_regression.sh")
            return 1
        
        # Generate HTML report
        generate_html_report(results, report_file)
        
        print("✅ Report generated")
        print("")
        print("=" * 50)
        print("View Report:")
        print("=" * 50)
        
        # Print file path
        file_path = f"file://{report_file}"
        print(f"Local file path: {file_path}")
        
        # Print server URL
        server_url = f"http://localhost:8080/index.html"
        print(f"Local server URL: {server_url}")
        
        print("")
        print("Start HTTP server with: bash scripts/serve_report.sh")
        print("=" * 50)
        
        return 0
    
    except Exception as e:
        print(f"❌ Error generating report: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(main())
