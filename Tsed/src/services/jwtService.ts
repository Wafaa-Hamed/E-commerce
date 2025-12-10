import jwt from 'jsonwebtoken';


export class JwtSevice{
    generateToken(payload :any):string{
        const secret =process.env.SECRET

        return jwt.sign(payload,secret!,{expiresIn:'1h'})
    }



}