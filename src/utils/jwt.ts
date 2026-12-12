import jwt, { type SignOptions } from 'jsonwebtoken';

interface JwtPayload{
    id:string,
    email:string,
    role:string
}

export const generateToken = (payload: JwtPayload)=> {
    const options: SignOptions = {
        expiresIn: (process.env.JWT_EXPIRES_IN || '1d') as NonNullable<SignOptions['expiresIn']>
    };

    return jwt.sign(payload, process.env.JWT_SECRET!, options)
}
