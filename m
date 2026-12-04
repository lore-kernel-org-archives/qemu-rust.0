Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A362606A33D
	for <qemu-rust@archiver.kernel.org>; Fri,  4 Dec 2026 15:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N23rXOh6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZVaO-0005Ow-Ie; Fri, 04 Dec 2026 10:52:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVaD-0005Nr-Kb
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:52:25 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVaB-0000g5-Rs
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:52:25 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so1071389d50.3
 for <qemu-rust@nongnu.org>; Fri, 04 Dec 2026 07:52:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399542; cv=none;
 d=google.com; s=arc-20260327;
 b=OSYL/58nkkYJkshaLkyRen1mP8lX97qyu19IeZb5Di+88sQFSUI1nYZdF8G05R2mKE
 RJPn5oIMyPPcgxueWlSwchjfoyryUdOcsK3a7hAM3UYGbwrvcVTz1qcGOb5m3POpMlkO
 TkRr2my62W0AzhUJYwgYFB7N0nHK8W+JUfvWIuHvOwX59qS/CW6PMbDP57xy39FZ0T/k
 wwvEqOJKqPQmLlCVuJT/maqMxc+irBBmVeWj+qcR0ImfYf27lp+W5C+2XT42hPblJ+c1
 RBWKq1zYvE3Tw9CWh7ikR0d8aEr4ka2rzRrOHLGB9PECJsTaTPW/lTfvmpQyxlkmu6mT
 9RAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 fh=1enay1kRtCrsgveLg6J17xrTHBiQUmkuA1+akyNkPP4=;
 b=KZYyfMRDrfgqS9oszUy5oLyj4dKaK+Gd7psuI6BAuthiQ5hvJWjHj8QQWeI3ISyZ8h
 q7VCXId3ymstm8G3YebuFJ/CQj3w519OItYPGdRAWjcVQAGz4i2k1EImZJoTra+n9Rfv
 Yw4G2O+85rkWxsNvbCBvEBGl5VWaD0agrCGduuj8AILpS/p9RkpX+Vw07ibIEOQdXOdY
 J44R3S1fAJreq1VjyKO8276ycBm51keLzl9TTYXOibG3VNq+TZ7VVWIe1Z/qVar4kspp
 Y7x8pTi6dlQ9AArYi0DoTmSYk+roIIZjleoHODBz2MdxsolH8bxKd5aqjMh3o4/zZ11O
 s/Zg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796399542; x=1797004342; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 b=N23rXOh6ST8NiRXKsX1oIZpirEaEN5c4OPN0Q6H+85DpsofAxAJNkV6MKsPnEC4MrF
 2cL+bk4Cyk/WaMqCJGrC/JuLPZvWvaAFUfFJ24I7UcHIFX7Uc0UEZREY0ATGpSJYEuLJ
 p40T4H91wBeovMCSYSi+WSw432yu1fk9/ZbS9DJwLW6kAmgu5XJFb4GhHuh9pGuw7nOi
 7mr8ZPOQLQh2DllgXiQ+F4NCYspdkBzbhOWV+QUzWamxrv59hxzBWTh0BSrBAGfXWjLW
 aaRjYl2BHUUgK8gKF9QsRcQU3RMC3f/rX41hLRjjxWXJgq+TgNBjB/74cdHCMEhbgBVZ
 isFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399542; x=1797004342;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=J3E/Zz+XND3N/z+fG+AxafmUlUibKvT1KaqXrLDFx6Y=;
 b=p5mqykgvB4ga9wrvAA4mMqR4VSlJqDynpW9XziwpZ2VjtqoQPvW7RKskQpm075hGq2
 8aYvaWiYjzVvdLOYcLTdnXFrJFUxECUS/ZvQkvZaMTeCQaMbAxqLj53M4n5V+fy40kc9
 qAmFfYMVWvwSsJ2tnxK1EwAfRkwCe+/h4airXqDHKCRVCU/v+/NSjj4aBx27MygdzLlP
 eNybzxUS5OZ2jVc9HCS/FnE9Qds6f0HOyCuT7sVsBIAR65b4ARQwQygPoPd8tojk7cdP
 UqppS2uIaHI+JaBuP+rR3qwdyrvg7tTBW88XOU2Wcj5gT1GXM4nzK1WNyiQDH/timnVl
 /tOA==
X-Forwarded-Encrypted: i=1;
 AL+hErEY+FGfAfJKGuYAGyGw+lS/rtfugUW5HG7MkQ1FZKZInuQbIZP7B+hnaY8svTXpTYvcLYSNB9AbxH0=@nongnu.org
X-Gm-Message-State: AB4q+uG3wkPVeIlcormFvs6qum60ihy9hV/+CxBLpMtl0nzNkggRKe5T
 q14/FcvPVSbeockMrMy3JKEmeTjx6TeWoXwb400O/a/vE3XhaaMbplPsOaLVLpQf/ErwJdChfNA
 RB4oyg7en54CGQQy2XZoui4oG4zgT8l4jljgt5Ozk9Q==
X-Gm-Gg: AZFdTZeXAEsvnCWa+Swh98b2Vkx90WTnen13UALFxTHZRbmHlOYumkPlmwu/lmlMWFu
 CDSFH2Z1IemJy8J4heX8YhqK2l+uXD0q42YCMtmot2Pn/ao9XVdRZThqU1V4eFlN9MviFxCT4By
 D+1DUppCOt0q7T3ouLLRxg6r2W9Evyt0fFByvBD6mMVHSY9YsJu/3LwX9UwluX5L35bJMjUWhoe
 YgKQ9XlePADRZhDEx5HLk9K4BiylNqstmO2fY1qUL0f9Pg7KEqTej0j92UmMPwzIo9F/NJadGnT
 5cJ5lwEajeGekb8f7w2ecFZMHbrFP0ISkGsGlzKsiqRDgwgGojjPGzO0nwUccEcBgyznTOHi1tQ
 6BSfURxOkcIvK5QF1qQJKcBLzVDx7mUsZ3kLHgCvXN6AYyZBvCD8tYfmSnOOAjbfprgjWEGMDhQ
 Xa+lls/20agRS3VVL/2l41LQ==
X-Received: by 2002:a05:690e:1905:b0:67c:3a93:638b with SMTP id
 956f58d0204a3-67f6a3bce26mr1079690d50.12.1796399542193; Fri, 04 Dec 2026
 07:52:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-5-peter.maydell@linaro.org>
 <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
In-Reply-To: <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 15:52:10 +0000
X-Gm-Features: Aa3M54p34uoNw6qfTX5W_NiWo9G_WilYBBAb2Nc2zS7qptz0pQ7_r1bGhlfFR1g
Message-ID: <CAFEAcA_JX4A3ZUhaAP9Sc6v-2KQZTLDrEC+u-i97x3duwUtY6g@mail.gmail.com>
Subject: Re: [PATCH 4/6] util/qemu_timer: Add timer_new_ns_guarded()
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:26, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > Add a timer_new_ns_guarded() function which is the same as
> > timer_new_ns() but takes a MemReentrancyGuard.
> >
> > There are a lot of different sub-flavours of timer_new() and
> > timer_init() wrappers which could have _guarded() versions added;
> > rather than adding half a dozen functions which have no callers,
> > start with just the one we want for the two devices we plan to make
> > use it.
>
> "... to make use *of* it" ? (I'm not a native speaker, though, so I might be
> wrong)

This is correct, though on reread perhaps a bit confusing.
It's "we plan to make the two devices use it" but rearranged
so that "the two devices" is the head of a noun phrase
and the rest is its subordinate defining clause.

Maybe better just to simplify to

"start with just the one we need right now".

> > Cc: qemu-stable@nongnu.org
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > ---
> >   include/qemu/timer.h | 27 +++++++++++++++++++++++++++
> >   1 file changed, 27 insertions(+)
> >
> > diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> > index 1287682de61..85504e2bc53 100644
> > --- a/include/qemu/timer.h
> > +++ b/include/qemu/timer.h
> > @@ -562,6 +562,33 @@ static inline QEMUTimer *timer_new_ns(QEMUClockType type, QEMUTimerCB *cb,
> >       return timer_new(type, SCALE_NS, cb, opaque);
> >   }
> >
> > +/**
> > + * timer_new_ns_guarded:
> > + * @type: the clock type to associate with the timer
> > + * @cb: the callback to call when the timer expires
> > + * @opaque: the opaque pointer to pass to the callback
> > + * @reentrancy_guard: A guard set when entering @cb to prevent
>
> Should be only "guard" instead of "reentrancy_guard" to match the parameter
> list below.
>
> > + *    device-rentrancy issues
>
> Missing "e" again in "rentrancy".

Wow, I apparently really love this typo :-)

> > + * Create a new timer with nanosecond scale on the default timer list
> > + * associated with the clock, and a reentrancy guard.
> > + * See timer_new_full for details.
> > + *
> > + * The timer returned must be freed using timer_free().
> > + *
> > + * The guard is optional, but if you aren't specifying it then
> > + * you can just use timer_new_ns() instead.
> > + *
> > + * Returns: a pointer to the newly created timer
> > + */
> > +static inline QEMUTimer *timer_new_ns_guarded(QEMUClockType type,
> > +                                              QEMUTimerCB *cb,
> > +                                              void *opaque,
> > +                                              MemReentrancyGuard *guard)
> > +{
> > +    return timer_new_full(NULL, type, SCALE_NS, 0, cb, opaque, guard);
> > +}
> With the doc comment fixed:
>
> Reviewed-by: Thomas Huth <thuth@redhat.com>

thanks
-- PMM

