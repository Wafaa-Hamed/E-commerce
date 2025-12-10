import { Next, Req, Res } from "@tsed/platform-http";
import { Middleware } from "@tsed/platform-middlewares";
import { Unauthorized } from "@tsed/exceptions";
import jwt from 'jsonwebtoken';


@Middleware()
export class AuthMiddleware {
    use(@Req() req:Req , @Res() res:Res, @Next() next:Next){
        const token =req.headers['auth'] as string
         if(!token){
        throw new Unauthorized("not found in header");
       }

    jwt.verify(token,process.env.SECRET!,(err:any,payload:any)=>{
            if(err){
                  throw new Unauthorized("error")
            }
            req.user=payload;

             if(payload.key==req.body.code){
                next()
             }
             else{
                throw new Unauthorized("not equal");
             }
       })                   
    }
    }



