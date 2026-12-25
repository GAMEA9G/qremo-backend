import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';
import { cookies } from 'next/headers'
import { decrypt } from './app/lib/session';
const protectedRoutes = ['/api/Syllabus']
const publicRoutes = ['/api/auth', '/signup', '/']

export async function middleware(req: NextRequest) {

  const response = NextResponse.next();
  const path = req.nextUrl.pathname

  const isPublicRoute = publicRoutes.includes(path)


  if (!isPublicRoute) {
    const cookie = await req.cookies.get('session')?.value
    const admin_token = await req.cookies.get('ADMIN_TOKEN')?.value
    console.log({
  admin_token_exists: !!admin_token,
  env_token_exists: !!process.env.ADMIN_TOKEN,
  tokens_match: admin_token === process.env.ADMIN_TOKEN,
  admin_token_length: admin_token?.length,
  env_token_length: process.env.ADMIN_TOKEN?.length,
});
    if (admin_token && process.env.ADMIN_TOKEN && admin_token === process.env.ADMIN_TOKEN) {
      return NextResponse.next()
    }
    else {
      if (cookie){
        const session = await decrypt(cookie)
        if (!session?.userId){
           return NextResponse.json(
          { message: "Unauthorized access 1" },
          { status: 401 }
        );

        }
      }
      else {
        return NextResponse.json(
          { message: "Unauthorized access 2" },
          { status: 401 }
        );
      }
    }
  }



  return NextResponse.next()
}



export const config = {
  matcher: ['/api/:path*']
};
