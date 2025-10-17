import React from 'react';
import { render, screen } from '@testing-library/react';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<ExampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<ExampleComponent />);
    
    // Check that component renders without errors
    expect(screen.getByRole('generic', { className: 'example-component' })).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'My Heading';
    render(<ExampleComponent title={title} description="Some description" />);
    
    const heading = screen.getByText(title);
    expect(heading.tagName).toBe('H1');
  });
});