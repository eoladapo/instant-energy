import { Admin } from '@prisma/client';

type SafeAdmin = Omit<Admin, 'password'>;

export interface AdminInterface {}
