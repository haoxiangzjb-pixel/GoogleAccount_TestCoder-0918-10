# Scraped Page Titles
titles = {
    'https://httpbin.org/html': 'Error: Status code 503',
    'https://example.com': 'Example Domain',
    'https://httpbin.org/json': 'Error: Status code 503',
}

if __name__ == '__main__':
    for url, title in titles.items():
        print(f'{url}: {title}')
