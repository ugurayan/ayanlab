import React, { useEffect } from 'react';
import { createPortal } from 'react-dom';

interface ModalProps {
  isOpen: boolean;
  onClose: () => void;
  title: string;
  children: React.ReactNode;
  size?: 'sm' | 'md' | 'lg' | 'xl' | '2xl';
}

export function Modal({ 
  isOpen, 
  onClose, 
  title, 
  children, 
  size = 'md' 
}: ModalProps) {
  // Prevent body scroll when modal is open
  useEffect(() => {
    if (isOpen) {
      document.body.style.overflow = 'hidden';
    } else {
      document.body.style.overflow = 'unset';
    }
    
    return () => {
      document.body.style.overflow = 'unset';
    };
  }, [isOpen]);

  if (!isOpen) return null;

  const sizeClasses = {
    sm: 'sm:max-w-sm',
    md: 'sm:max-w-md',
    lg: 'sm:max-w-lg',
    xl: 'sm:max-w-xl',
    '2xl': 'sm:max-w-2xl',
  };

  return createPortal(
    <div className="fixed inset-0 z-50 overflow-y-auto">
      <div className="flex min-h-screen items-center justify-center p-4 text-center sm:block sm:p-0">
        {/* Background overlay */}
        <div 
          className="fixed inset-0 bg-overlay/50 backdrop-blur-[2px] animate-fade-in" 
          aria-hidden="true" 
          onClick={onClose}
        />
        
        {/* Modal panel */}
        <div className={`inline-block w-full transform overflow-hidden rounded-2xl border border-line bg-canvas text-left align-bottom shadow-panel animate-pop-in sm:my-8 sm:w-full sm:align-middle ${sizeClasses[size] || sizeClasses.md}`}>
          {/* Header */}
          <div className="bg-canvas px-4 pb-4 pt-5 sm:p-6 sm:pb-4">
            <div className="flex items-center justify-between">
              <h3 className="text-lg font-semibold leading-6 tracking-tight text-ink">
                {title}
              </h3>
              <button
                type="button"
                className="text-ink-subtle hover:text-ink focus:outline-none"
                onClick={onClose}
              >
                <span className="sr-only">Close</span>
                <svg 
                  className="h-6 w-6" 
                  xmlns="http://www.w3.org/2000/svg" 
                  fill="none" 
                  viewBox="0 0 24 24" 
                  stroke="currentColor"
                >
                  <path 
                    strokeLinecap="round" 
                    strokeLinejoin="round" 
                    strokeWidth={2} 
                    d="M6 18L18 6M6 6l12 12" 
                  />
                </svg>
              </button>
            </div>
          </div>
          
          {/* Content */}
          <div className="px-4 pb-4 sm:p-6">
            {children}
          </div>
          
          {/* Footer - You can customize this part based on your needs */}
          <div className="bg-surface px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse">
            {/* Add action buttons here if needed */}
          </div>
        </div>
      </div>
    </div>,
    document.body
  );
}
