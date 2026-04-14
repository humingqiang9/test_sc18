// Tipo TypeScript para una respuesta de API genérica

export interface ApiResponse<T = unknown> {
  /** Estado de la respuesta (éxito o error) */
  success: boolean;
  
  /** Código de estado HTTP */
  statusCode: number;
  
  /** Mensaje descriptivo */
  message: string;
  
  /** Datos principales de la respuesta */
  data?: T;
  
  /** Información de paginación (opcional) */
  pagination?: {
    currentPage: number;
    totalPages: number;
    totalItems: number;
    itemsPerPage: number;
  };
  
  /** Errores detallados (en caso de fallo) */
  errors?: Array<{
    field?: string;
    message: string;
    code?: string;
  }>;
  
  /** Metadatos adicionales */
  metadata?: Record<string, unknown>;
  
  /** Timestamp de la respuesta */
  timestamp: string;
}

// Ejemplo de uso con un tipo específico
export interface User {
  id: string;
  email: string;
  name: string;
  createdAt: string;
}

// Tipo de respuesta específica para usuarios
export type UserApiResponse = ApiResponse<User | User[]>;
