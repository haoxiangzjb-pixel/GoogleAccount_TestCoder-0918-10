import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByText(/Hello, John!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders the component with the correct count', () => {
    render(<MyComponent name="Jane" count={5} />);
    
    const countElement = screen.getByText(/Count: 5/i);
    expect(countElement).toBeInTheDocument();
  });

  test('renders default count when no count prop is provided', () => {
    render(<MyComponent name="Alice" />);
    
    const countElement = screen.getByText(/Count: 0/i);
    expect(countElement).toBeInTheDocument();
  });
});