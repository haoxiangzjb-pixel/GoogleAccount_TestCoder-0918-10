import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockOnClick = jest.fn();
    const name = 'Jest';
    
    render(<SampleComponent name={name} onClick={mockOnClick} />);
    
    const headingElement = screen.getByText(/Hello, Jest!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('calls onClick when button is clicked', () => {
    const mockOnClick = jest.fn();
    const name = 'Test User';
    
    render(<SampleComponent name={name} onClick={mockOnClick} />);
    
    const buttonElement = screen.getByText(/Click me/i);
    fireEvent.click(buttonElement);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays the correct name in the heading', () => {
    const mockOnClick = jest.fn();
    const name = 'React Developer';
    
    render(<SampleComponent name={name} onClick={mockOnClick} />);
    
    const headingElement = screen.getByText(`Hello, ${name}!`);
    expect(headingElement).toBeInTheDocument();
  });
});