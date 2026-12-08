Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCE4606A32D
	for <qemu-rust@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GC4P9o3d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xawbF-0001i0-NI; Tue, 08 Dec 2026 09:55:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xawbC-0001h4-Dp
 for qemu-rust@nongnu.org; Tue, 08 Dec 2026 09:55:22 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xawbA-0005N6-L8
 for qemu-rust@nongnu.org; Tue, 08 Dec 2026 09:55:22 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4d6981c67so5912077b3.1
 for <qemu-rust@nongnu.org>; Tue, 08 Dec 2026 06:55:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741719; cv=none;
 d=google.com; s=arc-20260327;
 b=ZTpn1bfDHQh0hKDBlupG2QAA495mVz33+TatoXEOv0D8Xlwx5vQb+RsA4sIkQrAoNv
 OJ/aBoVjcwbjqiYa55q6Fq2vVfZWMuxWkYhCXeVqRQStYLF6Ie0ZOhpUP7XZSLPg5tsZ
 K1mT9/hjzYa6v8KPXSryShqrgjh71J+1Z6OZ9s3aX1bFDaK7Aq6+kXdGQniw/si7bDbu
 s2h7IXSt6GNnQUVcJyH7miYfVWugF614wzuKqfjLUnvGlrwrop+Z0gLROlwNTSKwJ769
 7VkBbkR6pyliGkn0sZmOnStzrJy6AFCshBfKALcMdd9rOqtlP5gnq8uE0oCqUNDkLIKF
 C+yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 fh=Bsm5WvB8TS9djCIlewZVcM8YybeYhVvi9NHOzhnADfY=;
 b=g/ahPB7HUTm4AS3q9GoGo6lzb6PpMqzjuMMDOowskCkou7XmyYCYhz+ILNEhavjHsy
 P8IySrTT3bFZ8FDvMYdz3D1kXWjSEaP9Xm6oC2DX0lUCBjS4hRyjC0K9hG97ipE8uTki
 KgSvtDIP9BWeV7ToZVu31OJfoprC4wD9nOyg7vPJnKXbYDTkJazux9uaW8hEuoiXbwBQ
 /zGs48GLLp7Y9SQYuWl6Dt2ZySNx9uK3mSoue7OBrCRAp/2qPKEmH2AkDyeU5NVE0ozF
 V6Ybcg1sCPpI9+C9GtYLbxY1XbKTmj0vtmaV/A1WCOyefOJuu1JOIo0faGs03+eTf+Bs
 pMtg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741719; x=1797346519; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 b=GC4P9o3dW684nUvrQwffh+J9MdNsLK26evD/Uor92ZSObjq/vpnhgSyRJWUYt5hsXY
 XuuccJl0/jWzxQuh8e/UCFtPywFKdKvZ+8GSml5wbPIteD4jBUHEfTAniKkvgTQqMQdu
 WIUwIFo4AOTpEJMyPrZMRLN7iPTpDiBFxc7Ri7DJ+BrXiuYUGPSa7S2lmutg2T/qjoSI
 y/F6jNOlgL81o6iOp4wzivaE81uu5avy/dLnia4TssER4278znnq5BXhHpB8pLfJPata
 AnTKKoGbBZ74MgCD+VvZE9xZyEiYHq1g1gBuKm9LR6jwQryydqK9Y5SM/Wa3INiSw9Ou
 ZUqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741719; x=1797346519;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wwW30jnYgTIoc2l/iBHsRs5lgRvMbnWapAl36p6PUFA=;
 b=vJSRkpvSxuQHmZ+1H/9rGDu88uJxqXEihWHwAljb705ktfgldVXwRhuiXivzff1Tx3
 EOXdEssmFadl2OZD+nEv1umiRB8z6tgPWi2sePdvgppQcrW5J4RY5djPWjVhAexhrJ2Q
 LEscAS/wD+EXiijqKJERigOqGK0WH+/ffz3XkSLLaNXEvNKDgZBwxVd/mVf6HTJ/vmlk
 pCqmTfCOU9aISuI1S9w7YhpyclGtENstU+/QWYasoXAhw0SlLhoSsr2V3fFz0X4+rhXp
 j9f8QxkcwgrAiihAn5KCDTuMfv0pHYHTQthZhYkBomQPmG9J0c7QG1Ae7vXUaBRK72A5
 r+aw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3asEPE4PdWO3rLDGYnEVgv+Jvxx+J9Qqd0W0VvNIiZj5Pe+JF6w0b4o+JdOMULwAmXQZ6XS+R5O0=@nongnu.org
X-Gm-Message-State: AB4q+uHbClhOmaLbtwVRoMIXwIcuPcnTQn7WQuttzSwlLh8WIZf68B8G
 XIP16WGaVGmqqOCB97W3v2otgMsCAG8zczArt87l7umNDMlpYzo8PPUyS2eWOkpnc9w9k93j1d0
 Bn88CLKSxolFdPH/Bv68qgI+GqYn5ZtOSFNDy0J7JIA==
X-Gm-Gg: AZFdTZeZSYvjyuQWlp4I6o7VMZeXEJNEoN/h5Pxgt9+Z/Oh1hfwu/glXWzV3Mrlgw3V
 lM5UkC1MtwlgCQFvpUDtEKobsr1t5iaxDE6sV14kBpCLG2XAi9vLFm84xYJ3tTPZUm8t0D7N97a
 47RCTAyI0qKzq2CaztRXQL00sq/98dQ31PlU4v9vRoyRpUCK/t+BO2dGHuJ0Yn/Mi7rjSIVEOh7
 scWj9KUll9DhzPXRR3QcvY4exz5rEajSiUCfGpzOMppVzgkoMv/l/PUfOWfmBuCcTE/CmYZ++TK
 vg7E5h47W2zwSlYBaH1gUTr8lIACKLi0EosuaWZ6pbfWMwW5D/hkYUD1dpI52V9OGRLCO6n/Y+M
 2cGRKUfQp0N3ccPGd8Uzz1qECPN2K+Ozl7VExRaNTUgDGbk7TROnvnD/rJIP57To/VfExxrvxY6
 qVEO+TCyu+le0EavEBj0fttePCJ+BBQJ7dihqaiXaVdQ==
X-Received: by 2002:a05:690c:78c:b0:8b4:dc54:1d1a with SMTP id
 00721157ae682-8b660d63f01mr65956207b3.31.1796741719050; Tue, 08 Dec 2026
 06:55:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-5-peter.maydell@linaro.org>
 <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
In-Reply-To: <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 8 Dec 2026 14:55:07 +0000
X-Gm-Features: Aa3M54pzA7CgfJhLiF5OsBPjVTJ4qQQjriz11agywPHs14Wt4zPqmCx6uTklHjA
Message-ID: <CAFEAcA-ZX1h9VaqwLhnDcp=Cozu9CM4YBetLayQ8kzEo4OfGmA@mail.gmail.com>
Subject: Re: [PATCH 4/6] util/qemu_timer: Add timer_new_ns_guarded()
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:26, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > Add a timer_new_ns_guarded() function which is the same as
> > timer_new_ns() but takes a MemReentrancyGuard.

> > +/**
> > + * timer_new_ns_guarded:
> > + * @type: the clock type to associate with the timer
> > + * @cb: the callback to call when the timer expires
> > + * @opaque: the opaque pointer to pass to the callback
> > + * @reentrancy_guard: A guard set when entering @cb to prevent
>
> Should be only "guard" instead of "reentrancy_guard" to match the parameter
> list below.

I opted to change the prototype to reentrancy_guard; this
makes it match the other timer APIs that take a guard.
(It does make the prototype have one slightly overlong line,
but that's better than making this one function use an
inconsistent argument name, I think.)

-- PMM

