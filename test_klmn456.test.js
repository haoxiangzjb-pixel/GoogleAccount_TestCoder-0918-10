import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('handles missing props gracefully', () => {
    render(<MyComponent />);
    
    // Should render without crashing even without props
    expect(screen.getByRole('div')).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { asFragment } = render(<MyComponent title="Snapshot Title" description="Snapshot Description" />);
    expect(asFragment()).toMatchSnapshot();
  });
});