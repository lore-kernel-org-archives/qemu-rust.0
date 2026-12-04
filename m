Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52501606A322
	for <qemu-rust@archiver.kernel.org>; Fri,  4 Dec 2026 15:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z2LvLsdk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZUqb-0003RQ-Uj; Fri, 04 Dec 2026 10:05:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUqa-0003QU-9v
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:05:16 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUqY-0005aK-M6
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:05:15 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b10d24345dso9121997b3.3
 for <qemu-rust@nongnu.org>; Fri, 04 Dec 2026 07:05:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396713; cv=none;
 d=google.com; s=arc-20260327;
 b=lw2D3VGfNbWgCLD9t3bCvZr1DhlxMZzGsfbIq1fOWn9rAsGHuWMTc1PGtqDpZY8N9c
 /J3C0KEIPvvk+kj3aFDtdoO3pxIULUA7hN7m8vLSMXORMq6P+sbKGLU+6+sklcO7O06S
 ZA0oTQQkqol0b7NDfy3/A3PDU+QHajiswS7sgNyX5sVWLfWF8dFZK1qYenQx/fCUD6U6
 UNdKeLhJ+3JT7+FwzpOfKvnJn/G8wh4VWY3Wud68vVzg25UoRaqSz0Qt8lSTX3Ac36zX
 VtgjfApT+DBVw924fWcpbBHGa1hriVhCA8TeTOiqb5xnh6rFwhE9jK5zLuW8QY8Ro9f1
 j7Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 fh=sVQUwZ9gNm1JCIpK/Pxy/wQ7sjAWcp14+OaY2DGs1ts=;
 b=F1gM/e4ZI3f+Zn91FaygEJPgGHzvwtEvmTgRkvKvsQipHq0Qm5gvIHYkZJCpBoHP4b
 ctE9GCK1T6n80lwuaIBl38PvTZp9rxzowmo9dkkvtv0x9h2MSduNy2bD9FPTlkzJhTdI
 gtGjUii24SCuoZoi7m6ZVMQLwOBisCHOMXrh2Por6GSGM+kjv2VSw0p2V2uUKyDgsOrg
 +0hTQ1sbtu7SMFoBveB0g7szhFrA5lnkVAr4QbshfQX3osyuqiCKqfU8R4xdGCu+Gzht
 Y9fpNpF5Vyc6QG8UV6wW6B7GExEpegytq62iJ0oyPAUIcn+VhdhAJbj7V6HWvy46vnp1
 b5DA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796396713; x=1797001513; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 b=z2LvLsdkVLEQRFQ9tltMLxZGI0Nq45m1tTRB4sGOy6vy0ycdenuXTt+ze6pkh3vU7Y
 zgg0kWECbAMpvYa6So+OwAcnAYKsgZApyyOyUk4/VMTEIMpEa+II1lgID2x4SibVrsuv
 mJ5+UX0YfLVtB2vAkMipFMotsM8q3JGyvNkbafjWJgxkFE90jktiBk/4R/WNoRg6B+x5
 caI5e4GUsqUnulOVWPApgO3Q2hhNL7v0u+7eZUp1do4Fc3ElyHkcjqaZn7zYZ94P6ATt
 LqawLlTnU3wuOfnV1BNLa4+Zm066TRJonjI8ThL7UAxEE+Xdy+UmiQGMmY7Ox2eTklIW
 qYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796396713; x=1797001513;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 b=K2PrSfnRMsxbCZahneiMNxsJVlF5F83HJKAHZpbifb2xg4GXktWw1wBQXM2xaZ8iSf
 hvt8f+O/qKarsVGSG7IUFiZPHjWKD7iSXXXEAKak9S2SdUG1L3M/W9ZacQyoXvGYF+u+
 iZwNoSxa4/LEYVvYpjxVMrYTxiLQIvHuNbhWrpxLBYHjhBYSNImTPvL795NnyEtbCUyl
 qX1vPBUndC4+oAQeyFRYEnTmLRw6pyNJW895cRpFegx7Oj4wwfvHycgyvIEyZz4dYS3Y
 ST+n3X3k/t/u9VBo42CCMcLZBEdNLkv8RxLWWt7k/oCAeNNGttzVFZrON0JFntej1hAe
 Z4QQ==
X-Forwarded-Encrypted: i=1;
 AL+hErErhGudjKxagATDBtsQg6xdzZEz+UZNFgXAOZoMilooktpnh3eD6KW57Grmp6f55GlngdLZu35Rg1c=@nongnu.org
X-Gm-Message-State: AB4q+uF4C+YLz1C4L/pu9qMB9SURya3vq511vkGxQ6ocv6dEsl2aeh/s
 K3n8iX5ADb5ghdc2SrZPoINwg18ZUoV38PvhGP4Ihn+yStmnozcH9C8nFcYKtOmvoXXJysOv2yY
 kxriQLtlFE53ndwMch/MWk/xX9LADX0HzvjDeoZAZTw==
X-Gm-Gg: AZFdTZf4+iPqB6wQB+ZnJ1W8pjd52X7joSPqWMM5mKnEB0GsjZGywLcA6KNkhwT703B
 fjY1AeU+PtCvkcgkIAmHKJVbQnOOOrUdI49usnL2FuRzU8TDW7dVerzm0fhBeGGJjYYcBzDJxNK
 1QFQXJYyQYZlm1owCHrs/FbcSvw1yNLIb9k8Hz6TO+8EJINn9i+2/9yM+Pl5gn6r2HeH4GRV7My
 w0Z6Nwpar/MJLUhjLbn4yTTBtZeow28bAXN/ocGQQB+CiaS10sHfYjjU3DEqN5JTU9gx0EGW+E/
 DrE0qxZM7LChOlt5ey6rfkm1b0gBpyoPbSA9D0PgkRuBPGYg/UvsG/wjm2+3u1MQXPlgIaUabcR
 uEB5ggWVePMn6eQu1sWSZNIXGOzCnmwRjboL31DsWQjES+EvMrzwgJLA8bhef5+oZd9ydkfpzMS
 FGSbFal+ChESbejd8+XWNf
X-Received: by 2002:a05:690c:29b:b0:8b5:61d:f3ff with SMTP id
 00721157ae682-8b660d8ba18mr13465277b3.46.1796396713202; Fri, 04 Dec 2026
 07:05:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-3-peter.maydell@linaro.org>
 <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
In-Reply-To: <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 15:05:01 +0000
X-Gm-Features: Aa3M54r79dgv20RKJF9dM2SGi26K_Bw21AIVN9urhvUTIkj8-HrmA79PvIMhkeM
Message-ID: <CAFEAcA-xLe0Wd+ub94Y5LhiytTSvY1yvwKFpWJ9D=i7OfNoEpA@mail.gmail.com>
Subject: Re: [PATCH 2/6] util/qemu-timer: Add optional reentrancy guard to the
 timer API
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1135.google.com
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

On Fri, 4 Dec 2026 at 15:00, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> >
> > +static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
> > +                               MemReentrancyGuard *reentrancy_guard)
>
> Would it make sense to pass one single "QEMUTimer *" as parameter to this
> function instead of the three parameters? I think all callers should have
> the "QEMUTimer *", so IMHO this would be nicer.

We can't do that, for the same reason that timerlist_run_timers()
has to copy various fields out of the QEMUTimer* ts that it has
into local variables rather than using them in-place -- this
function runs with the timer list mutex unlocked, and both other
code and the callback itself can modify the timer list and
potentially delete the timer.

thanks
-- PMM

