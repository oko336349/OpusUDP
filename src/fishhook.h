// Copyright (c) 2012, Facebook, Inc.
// All rights reserved.
// Licensed under the BSD 2-Clause License.

#ifndef FISHHOOK_H
#define FISHHOOK_H

#import <stddef.h>
#import <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// إعادة توجيه الدوال الديناميكية (Hook)
// الوصف:
// - symbol: اسم الدالة في المكتبة (مثل "open" أو "malloc")
// - replacement: مؤشر الدالة البديلة التي نريد تنفيذها
// - replaced: مؤشر سيتم تعبئته بعنوان الدالة الأصلية (اختياري، يمكن NULL)
int rebind_symbols_image(void *header,
                         intptr_t slide,
                         const char *symbol_name,
                         void *replacement,
                         void **replaced);

struct rebinding {
    const char *name;       // اسم الدالة المستهدفة
    void *replacement;      // الدالة البديلة
    void **replaced;        // (اختياري) عنوان الدالة الأصلية
};

// الواجهة الرئيسية: تمرير مصفوفة من الـ rebinding
// لإعادة توجيه عدة دوال دفعة واحدة
int rebind_symbols(struct rebinding rebindings[], size_t rebindings_nel);

// إعادة توجيه دالة واحدة فقط (اختصار)
int rebind_symbol(const char *symbol_name, void *replacement, void **replaced);

#ifdef __cplusplus
}
#endif

#endif // FISHHOOK_H
