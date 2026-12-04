Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4FF606A330
	for <qemu-rust@archiver.kernel.org>; Fri,  4 Dec 2026 15:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NZH6PZxI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZUm2-00023C-A7; Fri, 04 Dec 2026 10:00:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUlr-00020K-Hr
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:00:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUlp-0008LG-FO
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:00:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796396419;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=5TY8qSwBCVSUv1s9XMPLqU8EnvJGS7BSlOuhwz1mpzU=;
 b=NZH6PZxICq29G2DRC4sQdW+YBMTc4oSap8PsMTwlAh5JSrdw5pgttmWFLOAiKDWaliHX3t
 RXplH27XVyMtlp0bG6LmUhFs3GGiO9pfmc7uKySPNeqVVyW0mVOdIP+/4k75eDM3dTMPbm
 GOXnR3tWNv7Uk+9X7CHEOL9pWWptMDE=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-669-uwxwXuqUPhKLq1Pcw_DD2A-1; Fri, 4 Dec 2026 15:00:15 +0000
X-MC-Unique: uwxwXuqUPhKLq1Pcw_DD2A-1
X-Mimecast-MFC-AGG-ID: uwxwXuqUPhKLq1Pcw_DD2A_1796396414
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4ad3d35e899so7092395e9.1
 for <qemu-rust@nongnu.org>; Fri, 04 Dec 2026 07:00:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796396414; x=1797001214;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5TY8qSwBCVSUv1s9XMPLqU8EnvJGS7BSlOuhwz1mpzU=;
 b=UzOBgVohZgq6d849OZ0UB5tZTrerzU0EfBA03EpFdhdtWuFDURAA7ZqKKaSbL2mFZ7
 3W3sEeUDPHrR7tfZmXLiXf6Y4OGKPgT/Lflp49K6zE8aOIXyopJxPIlUqXTGj8cdI8mP
 XkrG0Jif1lK4ItdmdErdnROtS40GjmvBmQ4+j0GOagrJzdukZPkHBqVbBLmKrzoON12R
 t4ohhPDivEfFsrBVHjH8eAGTGLm89zAmsUmM6Y7FSX1F81Y8kgRVFRJ2Eci/uyS7H3Zn
 1mr6QC55TCyp+WKuqI+h1cXApsCaceKdn9iU5g7ErZ1XDRCFye3qr3KNV45jIDMgEagQ
 DgZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH7xaFySsOiFGpJ9shuHK26uOKOimyeULqqoKFUoOkTFbTzaUgxFwOjZqU4tNUOQFltGpZrS1Ms/Uo=@nongnu.org
X-Gm-Message-State: APuU4Z8U/z6Z/Hj1tdHved2BQL8HntcpaKGoQenQrvcCZKv/nao/N0VS
 K38vgAYbNDX3G6AiZvuUxJKt3oqGgf7ps9qfM4pk/UVUVW82ff3/oknlq/ZKS80MWlzCPsosJsn
 GCfMA9v745VQl+zaQaXPHR3e8H8fcBBtPNC8J5vN6DSxw1DJqPeThvME=
X-Gm-Gg: AZFdTZcDzJACofbG9hcVy9oBYRlI325hJS2h4NXDEF+xvR/j/0nuXmFMqPLs2+1FDzp
 CLs+bBZ7qmsEokmj3vFwVJPrbw1OgzB1ZqnrtIm+PIwpBMdOptMclDhXaHrPR7w8UwkkiswS98y
 M30GmB4qs/eKqDP9p/TakaB3zuryu+nDzZ/krcTUJdYL1xE4C1I43X3TFnrYzkgpQGAogTMtfAs
 tYv7KqLEpelnrUp0faPfk3V1Oi5KMveiLepiyez6YBcgVrQqwPiVX9VZFaYQ1KSwnmmXl07C5s3
 5ZRIcqevoNCxcrWlYFqOaFelBcAU6qsXSz/Uo1Gj1dIpNzFze/ZDWzNjFfQfoiYhDafcEmBPoCK
 11SSgRPA7LgptafbrNJBx9U+j4bT42wbuwLdeyQt+KsQ=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:a60a:fc8 with SMTP id
 5b1f17b1804b1-4bbeb90c4e5mr47427035e9.35.1796396412714; 
 Fri, 04 Dec 2026 07:00:12 -0800 (PST)
X-Received: by 2002:a05:600c:4ed3:b0:4bb:a60a:fc8 with SMTP id
 5b1f17b1804b1-4bbeb90c4e5mr47424025e9.35.1796396410693; 
 Fri, 04 Dec 2026 07:00:10 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm176667225e9.2.2026.12.04.07.00.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:00:10 -0800 (PST)
Message-ID: <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
Date: Fri, 4 Dec 2026 16:00:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] util/qemu-timer: Add optional reentrancy guard to the
 timer API
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-3-peter.maydell@linaro.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-3-peter.maydell@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: U4lKzFTe7bUV2Nii3JobkmBrjXzoyEquUCEryjsWH7c_1796396414
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-rust@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: QEMU Rust-related patches and discussion <qemu-rust.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-rust>
List-Post: <mailto:qemu-rust@nongnu.org>
List-Help: <mailto:qemu-rust-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-rust>,
 <mailto:qemu-rust-request@nongnu.org?subject=subscribe>
Sender: qemu-rust-bounces+qemu-rust=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> It's common for devices that use QEMU timers to do things in their
> timer callbacks that may either directly be a DMA operation, or to
> call out to other device models (e.g.  by setting an interrupt) that
> might indirectly trigger a DMA operation.  If the guest can arrange
> for that DMA operation to be to an address which is in the device's
> own memory-mapped registers, the device code will be re-entered in a
> way it doesn't expect.
> 
> Our mechanism for avoiding that is the MemReentrancyGuard.  We
> automatically set that when calling into a device's memory operation
> read and write functions, and if the device directly uses the QEMUBH
> API they can ask for the BH callbacks to be guarded (via e.g.
> aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
> callback the device has to manually enable its guard.  We did that
> for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
> reentrancy guard in timer functions").
> 
> To make it less awkward for devices to enable a reentrancy guard for
> their timer callbacks, add support for the guard to the QEMU timer
> API, in the same way that we did for the BH API in commit 9c86c97f12
> ("async: Add an optional reentrancy guard to the BH API").
> 
> In this commit, we add the MemReentrancyGuard pointer to the QEMU
> timer struct, and if it is set we engage it across the callback.
> This will do nothing yet because we don't expose any API changes to
> allow it to be set up when the timer is initialized.
> 
> Note that it is OK to write to reentrancy_guard->engaged_in_io even
> after the callback has returned and potentially might have e.g.
> deleted a timer, because we are going to require that the guard
> structure itself remains valid.  The expected guard is the one in the
> DeviceState struct, and devices shouldn't be deleting themselves in
> timer callbacks, so this should be OK.  (It's also an implicit
> requirement for other uses of the reentrancy guard mechanism.)
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/qemu/timer.h |  2 ++
>   util/qemu-timer.c    | 31 +++++++++++++++++++++++++++++--
>   util/trace-events    |  3 +++
>   3 files changed, 34 insertions(+), 2 deletions(-)
> 
> diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> index 8e7c217306b..11bcc3f0d36 100644
> --- a/include/qemu/timer.h
> +++ b/include/qemu/timer.h
> @@ -4,6 +4,7 @@
>   #include "qemu/bitops.h"
>   #include "qemu/notify.h"
>   #include "qemu/host-utils.h"
> +#include "qemu/mem-reentrancy.h"
>   
>   #define NANOSECONDS_PER_SECOND 1000000000LL
>   #define MICROSECONDS_PER_SECOND 1000000LL
> @@ -88,6 +89,7 @@ struct QEMUTimer {
>       QEMUTimerCB *cb;
>       void *opaque;
>       QEMUTimer *next;
> +    MemReentrancyGuard *reentrancy_guard;
>       int attributes;
>       int scale;
>   };
> diff --git a/util/qemu-timer.c b/util/qemu-timer.c
> index f7920130854..6658e5e623d 100644
> --- a/util/qemu-timer.c
> +++ b/util/qemu-timer.c
> @@ -31,6 +31,7 @@
>   #include "system/replay.h"
>   #include "system/cpus.h"
>   #include "hw/core/cpu.h"
> +#include "trace.h"
>   
>   #ifdef CONFIG_POSIX
>   #include <pthread.h>
> @@ -362,6 +363,7 @@ void timer_init_full(QEMUTimer *ts,
>       ts->scale = scale;
>       ts->attributes = attributes;
>       ts->expire_time = -1;
> +    ts->reentrancy_guard = NULL;
>   }
>   
>   void timer_deinit(QEMUTimer *ts)
> @@ -388,11 +390,33 @@ static void timer_del_locked(QEMUTimerList *timer_list, QEMUTimer *ts)
>       }
>   }
>   
> +static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
> +                               MemReentrancyGuard *reentrancy_guard)

Would it make sense to pass one single "QEMUTimer *" as parameter to this 
function instead of the three parameters? I think all callers should have 
the "QEMUTimer *", so IMHO this would be nicer.

Anyway, either way:
Reviewed-by: Thomas Huth <thuth@redhat.com>


> +{
> +    /* Run the timer cb, optionally with a reentrancy guard engaged. */
> +    bool last_engaged_in_io = false;
> +
> +    if (reentrancy_guard) {
> +        last_engaged_in_io = reentrancy_guard->engaged_in_io;
> +        if (last_engaged_in_io) {
> +            trace_reentrant_timer(cb, opaque);
> +        }
> +
> +        reentrancy_guard->engaged_in_io = true;
> +    }
> +
> +    cb(opaque);
> +
> +    if (reentrancy_guard) {
> +        reentrancy_guard->engaged_in_io = last_engaged_in_io;
> +    }
> +}
> +
>   static void timer_fire(CPUState *cpu, run_on_cpu_data data)
>   {
>       QEMUTimer *t = data.host_ptr;
>   
> -    t->cb(t->opaque);
> +    timer_run_callback(t->cb, t->opaque, t->reentrancy_guard);
>   }
>   
>   static bool timer_mod_ns_locked(QEMUTimerList *timer_list,
> @@ -571,6 +595,8 @@ static bool timerlist_run_timers(QEMUTimerList *timer_list)
>       current_time = qemu_clock_get_ns(timer_list->clock->type);
>       qemu_mutex_lock(&timer_list->active_timers_lock);
>       while ((ts = timer_list->active_timers)) {
> +        MemReentrancyGuard *reentrancy_guard;
> +
>           if (!timer_expired_ns(ts, current_time)) {
>               /* No expired timers left.  The checkpoint can be skipped
>                * if no timers fired or they were all external.
> @@ -595,10 +621,11 @@ static bool timerlist_run_timers(QEMUTimerList *timer_list)
>           ts->expire_time = -1;
>           cb = ts->cb;
>           opaque = ts->opaque;
> +        reentrancy_guard = ts->reentrancy_guard;
>   
>           /* run the callback (the timer list can be modified) */
>           qemu_mutex_unlock(&timer_list->active_timers_lock);
> -        cb(opaque);
> +        timer_run_callback(cb, opaque, reentrancy_guard);
>           qemu_mutex_lock(&timer_list->active_timers_lock);
>   
>           progress = true;
> diff --git a/util/trace-events b/util/trace-events
> index df549646d12..45763bca80f 100644
> --- a/util/trace-events
> +++ b/util/trace-events
> @@ -85,6 +85,9 @@ qemu_mutex_lock(void *mutex, const char *file, const int line) "waiting on mutex
>   qemu_mutex_locked(void *mutex, const char *file, const int line) "taken mutex %p (%s:%d)"
>   qemu_mutex_unlock(void *mutex, const char *file, const int line) "released mutex %p (%s:%d)"
>   
> +# qemu-timer.c
> +reentrant_timer(void *cb, void *opaque) "timer callback %p opaque %p"
> +
>   # vfio-helpers.c
>   qemu_vfio_dma_reset_temporary(void *s) "s %p"
>   qemu_vfio_ram_block_added(void *s, void *p, size_t size) "s %p host %p size 0x%zx"


