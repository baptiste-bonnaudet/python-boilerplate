#!/usr/bin/env python3
"""Installer"""

from setuptools import find_packages, setup

REQUIREMENTS = [
    "google-cloud-logging==3.5.0",
    "python-json-logger==2.0.1",
]

setup(
    name='boilerplate',
    description='Boilerplate for Python projects',
    long_description=open('README.md').read(),
    author='baptiste.bonnaudet',
    author_email='baptiste.bonnaudet@gmail.com',
    packages=find_packages(where='src'),
    package_dir={'': 'src'},
    setup_requires=['setuptools_scm'],
    use_scm_version={'local_scheme': 'dirty-tag'},
    install_requires=REQUIREMENTS,
    include_package_data=True,
    keywords='',
    url='https://github.com/',
    download_url='https://github.com/',
    platforms=['OS Independent'],
    entry_points={},
)
