from setuptools import setup, find_packages

setup(
    name='apiverve_useconomicindicators',
    version='1.2.9',
    packages=find_packages(),
    include_package_data=True,
    install_requires=[
        'requests',
        'setuptools'
    ],
    description='US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history=true.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/economicindicators?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)
