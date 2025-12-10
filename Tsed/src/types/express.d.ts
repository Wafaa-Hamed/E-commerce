declare global { //معناها: "رح أعدل أنواع موجودة على مستوى المشروع كله". 
  namespace Express {//TypeScript تستخدم namespace لتحديد أي شيء مرتبط بمكتبة معينة.
// هنا بنعدل نوع Request من مكتبة Express.
    interface Request {
      user?: any; //"الـ Request (req) ممكن يحتوي خاصية user، وهي اختيارية (?) وممكن تكون أي نوع (any).
    }
  }
}

export {};
/*

هاد الكود اسمه type augmentation.

وظيفته: إضافة خصائص جديدة لكائن موجود (مثل req) بحيث TypeScript يفهمها ويمنع الأخطاء عند الكتابة.

بدون هاد، TypeScript ما رح يعرف إن req.user موجود ويرميلك الخطأ:

*/