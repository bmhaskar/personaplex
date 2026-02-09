type ENV = {
  VITE_QUEUE_API_PATH: string;
  VITE_QUEUE_API_URL: string;
  VITE_ENV: 'development' | 'production';
};

const parseEnv = (): ENV => {
  const VITE_QUEUE_API_PATH = import.meta.env.VITE_QUEUE_API_PATH;
  const VITE_QUEUE_API_URL = import.meta.env.VITE_QUEUE_API_URL;
  
  if (!VITE_QUEUE_API_PATH) {
    throw new Error("VITE_QUEUE_API_PATH is not defined");
  }

  if (!VITE_QUEUE_API_URL) {
    throw new Error("VITE_QUEUE_API_URL is not defined");
  }

  return {
    VITE_QUEUE_API_PATH,
    VITE_QUEUE_API_URL,
    VITE_ENV: import.meta.env.DEV ? 'development' : 'production',
  };
};

export const env = parseEnv();
