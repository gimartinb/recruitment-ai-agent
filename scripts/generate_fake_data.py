#!/usr/bin/env python3

################################################################################
# RECRUITMENT AI AGENT - FAKE DATA GENERATION SCRIPT
# Generates test data into artifacts/fake_data/
# Usage: python3 scripts/generate_fake_data.py
# Exit code: 0 on success, 1 on failure
################################################################################

import os
import sys
import json
import random
from datetime import datetime
from pathlib import Path

def get_project_root():
    """Get project root from script location"""
    script_dir = os.path.dirname(os.path.abspath(__file__))
    return os.path.dirname(script_dir)

def create_directories(base_path):
    """Create necessary directories"""
    os.makedirs(f"{base_path}/resumes", exist_ok=True)
    os.makedirs(f"{base_path}/job_profiles", exist_ok=True)
    os.makedirs(f"{base_path}/user_profiles", exist_ok=True)

def generate_resumes(output_dir, count=5):
    """Generate fake resume files"""
    titles = ["Senior Engineer", "Staff Engineer", "Director", "VP Engineering", "Principal Engineer"]
    companies = ["TechCorp", "CloudSys", "DataFlow", "NetWorks", "DevOps Inc"]
    skills_list = [
        ["Kubernetes", "AWS", "Docker"],
        ["Python", "Go", "Rust"],
        ["React", "Vue", "Angular"],
        ["Terraform", "CloudFormation", "Ansible"],
        ["PostgreSQL", "MongoDB", "Redis"]
    ]
    
    for i in range(1, count + 1):
        resume = f"""CANDIDATE {i}
{random.choice(titles)}
contact{i}@example.com | (415) 555-{1000+i}

PROFESSIONAL SUMMARY
{15 + i*2} years of experience in technology and engineering.
Expert in {', '.join(random.choice(skills_list))}.
Strong team leadership background.

EXPERIENCE
{random.choice(titles)} - {random.choice(companies)} Inc. (2020-Present)
- Led team of {10 + i*2} engineers
- Designed and implemented major infrastructure
- Reduced costs by {20 + i*5}%
- Managed ${1 + i}M annual budget

Director of Engineering - Previous Company (2017-2020)
- Built platform from scratch
- Scaled team from 5 to {20 + i*3} engineers
- Implemented compliance frameworks

SKILLS
- {', '.join(random.choice(skills_list))}
- AWS, GCP, Azure
- Team Leadership, Strategic Planning
- {random.choice(["FedRAMP", "SOC2", "HIPAA"])} Compliance

EDUCATION
BS Computer Science, UC {random.choice(["Berkeley", "Stanford", "MIT"])}
"""
        with open(f"{output_dir}/resumes/resume_{i:03d}.txt", 'w') as f:
            f.write(resume)
    
    print(f"✅ Generated {count} test resumes")

def generate_job_profiles(output_dir, count=5):
    """Generate fake job profile files"""
    companies = ["Databricks", "Scale AI", "Notion", "Stripe", "Rippling"]
    locations = ["San Francisco, CA", "Remote", "New York, NY", "Seattle, WA", "Austin, TX"]
    titles = ["VP Infrastructure", "Director Engineering", "Staff Engineer", "Principal Engineer", "Engineering Manager"]
    
    for i in range(1, count + 1):
        job = {
            "id": f"job_{i:03d}",
            "title": titles[i-1],
            "company": companies[i-1],
            "location": locations[i-1],
            "location_type": random.choice(["onsite", "remote", "hybrid"]),
            "salary_min": 200000 + i*10000,
            "salary_max": 300000 + i*10000,
            "match_score": 92 - (i-1)*2,
            "description": f"We are looking for a {titles[i-1]} to join {companies[i-1]}",
            "recruiter": {
                "name": f"Recruiter {i}",
                "email": f"recruiter{i}@company.com",
                "phone": f"(415) 555-{2000+i}"
            },
            "hiring_manager": {
                "name": f"Manager {i}",
                "email": f"manager{i}@company.com",
                "phone": f"(415) 555-{3000+i}"
            }
        }
        with open(f"{output_dir}/job_profiles/job_{i:03d}.json", 'w') as f:
            json.dump(job, f, indent=2)
    
    print(f"✅ Generated {count} job profiles")

def generate_user_profiles(output_dir, count=10):
    """Generate fake user profile files"""
    for i in range(1, count + 1):
        user = {
            "id": f"user_{i:03d}",
            "name": f"Test User {i}",
            "email": f"user{i}@test.com",
            "years_experience": 10 + i,
            "skills": random.sample([
                "Kubernetes", "Docker", "AWS", "GCP", "Azure",
                "Python", "Go", "Rust", "JavaScript", "Java",
                "React", "Vue", "Angular", "PostgreSQL", "MongoDB"
            ], 3),
            "target_roles": ["Staff Engineer", "Principal Engineer", "VP Engineering"],
            "preferred_location": random.choice(["Remote", "Hybrid", "On-site"]),
            "created_at": datetime.utcnow().isoformat() + "Z"
        }
        with open(f"{output_dir}/user_profiles/user_{i:03d}.json", 'w') as f:
            json.dump(user, f, indent=2)
    
    print(f"✅ Generated {count} user profiles")

def main():
    """Main function"""
    try:
        project_root = get_project_root()
        artifacts_dir = os.path.join(project_root, "artifacts", "fake_data")
        
        print("=" * 50)
        print("Generating Fake Test Data")
        print("=" * 50)
        print(f"Project Root: {project_root}")
        print(f"Output Directory: {artifacts_dir}")
        print("")
        
        create_directories(artifacts_dir)
        generate_resumes(artifacts_dir, count=5)
        generate_job_profiles(artifacts_dir, count=5)
        generate_user_profiles(artifacts_dir, count=10)
        
        print("")
        print("=" * 50)
        print("✅ Fake data generated successfully")
        print(f"Data stored in: {artifacts_dir}")
        print("=" * 50)
        return 0
    
    except Exception as e:
        print(f"❌ Error generating fake data: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(main())
