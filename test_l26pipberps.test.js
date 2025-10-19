import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if the description is rendered
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders with empty props', () => {
    render(<MyComponent title="" description="" />);
    
    // Check if empty values render without errors
    expect(screen.getByText('')).toBeInTheDocument();
  });

  test('renders different values correctly', () => {
    const title = 'Another Title';
    const description = 'Another Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });
});