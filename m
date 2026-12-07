Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945B2606A31D
	for <qemu-rust@archiver.kernel.org>; Mon,  7 Dec 2026 18:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDDpuPkl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xadKt-0006Zz-SE; Mon, 07 Dec 2026 13:21:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@gmail.com>)
 id 1xadKj-0006ZE-7s
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 13:21:05 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <stefanha@gmail.com>)
 id 1xadKe-00046O-WD
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 13:21:02 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b167ffd132so5015034a12.1
 for <qemu-rust@nongnu.org>; Mon, 07 Dec 2026 10:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667658; cv=none;
 d=google.com; s=arc-20260327;
 b=lLDUsM6Mly0QJawE4lffEC0/Z5Kq0oePvHJBph2X+DrCBXirPwWPqwuC7Cz72rDkit
 8+Qfge4nl8afapyp5pC5mMFr+5bMxBoEwx4Gz4XPPCeZNbMPys/CIfb7EW715Bs+sow9
 7pxEd9p+jrB9Ayy59x5vPda2Kco9aA9FE7BHB0Y4U588pFgpjPm8FZQKHYSxz8fLEczP
 4ii0quHYWRnygoZLGQx5VpGl4n8bj3dn+e/pvjDOEGHLStKC9yl0D729RU19Ku3plYmK
 XCwguPmBiOM6wvPUw2wZFXck1o4Hz/qme6Zll2yeMP7oTdD0d8ewAX3NexWtcv/52YZf
 t53Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 fh=WV/6HgT328aQUbANwAZdn+un6ewgiorM3boF99Z67oU=;
 b=WEU0CFa804iRrWajivXktfK6at/pWDiOrFmcLtysl5HprTR9xrOSrUNO2tdPKug0yj
 NwOY7mJg29NJg9ce9KdNkuXYFTOKRK4WEqpq0u2/5u4hxNzeQ0/yepH16BHex0Uhq38e
 UCDJ1qcO/qEbDEoV+JKhYxtU6DyQuyMMmaA+VkEijZ0NeCLY28GiDBdkyvVLsg2lK0TU
 JkmS02Yg7shURGEX/4tt8cBcxugc8Ch1F87SQO7h8sIIxlYd7jO2r8cQhKpExMFxY7As
 gwQiskinhGGpYO+sLyRle5v2kp+OFtYX3afy11kwYsvItOVJhkCthWG+SlpIGHAdyNYj
 2xOw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667658; x=1797272458; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 b=QDDpuPklri0IrFeDUjeKI8TCcBhsxGdk6FwPrTPd3pqwK7IL1qWhb14i8ZSlmbt0k2
 +wl4viR0LkBvjqXBVmJTGli+pKDYkbyi/N3+trW6AvztTArm5swbB1u5rOO8PXhY+xW6
 RWbl+JgzFXzJPhuNA5+hX5FCjQWeG43bIQ9b8Bkgt9i/Lyx9Xx4mzRbrJl4unbi8Mldm
 7vV1+NTEZVfab+yyjt1XQsA8ZvXuil7ImfCOGIhoRvu66sEziZ7th5n/q7kHvPmk692w
 4E+2xOGJ+1T06qvwsM/d1Qy37Bd+FcXdYAgGXBitdD0fRnSMMj2wucMBpInarCSSIpyW
 zU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667658; x=1797272458;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1bm5H4YCCPtZxx+d7FdRA99kuBK5/fd8uvYWkMfIJeE=;
 b=kzK2bFQFk1o06XO3qSB9Qaa16BW7yJI5vGtDQI3M7MY4M2syf4v/BrkxyXbOQBmCbl
 yOV/E1L671Jx19Big+Nyx95dbhJbpPQgf/x6wGPTZgHA1oD+ZAcYpMQC4nmER3ixJIyO
 xqXEPNBFlbD8HjqnTDOFO10rNxnlPkHT8MWuDuBpSRcZPoTrA5EQ2Clwh3ppfTC9WkEz
 guF8jvP16/nPstvl8IVzbNAj1NGcIjzFITefFvOaFIPX4VcNOQNqmjlVT9jRBE4Y+vLO
 TCsVwf8+MTva0swWk6nFlGnoXN/ThKlEdZxmUj9Tpn5oOisR+C8YmevIt4mgL7vBRTF3
 3MzA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbnBY2gQ90qPkFo2Qxm7F2qoekT0ijuOBkYBBiFXItkPg+zPOChA4bhueRTp4gHMVS3T0UzbtbYGg=@nongnu.org
X-Gm-Message-State: AB4q+uEJbWAteIytrYz7y0woey9VwPejNabE6MbfUixT+7BAh+fB8WDi
 yYURZt3if5lNL460uWrXbusVaPP/sjtT8bk9bHi+9rcj9OV1hSX1mCoTJntxo1neQef4nCVxxli
 Bz4FD5urYYTZV/KR9oSIb0wx/31UGPjs=
X-Gm-Gg: AZFdTZfIu1KX5hFa9QtZBLrtX5vqHUBgsuDcHYgKdU9T+oKI3DogkAKocoqa6EOO3cF
 61JvdWa8B7Uf0nRjk/cNUUQfsVyIb0LG5rTMTbYqt5v95L8OK70+0T2lK1y/GonscqkrYMNzDIL
 lu1sb9WqTrr8UThtIwuZqB7Hw2RmYXm5dAKK9CK+PaW0YDv+OLqjQquVLoKPEXSVk8vpb8Hm/GW
 NfZDHew7qFhqRuxecQAEGhxZ/jdu3D5UFx3vFhHrlXISuaD3QrsaUqY1XbiH2l4UYBbYwfZz34W
 rN6hy5IYvsOnGgePc9oH4sGnmK3d1CkJn+1hJdzt+6rXlvJ81xINwqbvUoOmT8UgTDNogy+kkwL
 z6I1NLyW7t5yR4xQEPaBUiqTdsceARagQkGLdQqEpALs/NXFckG++iSAZccpHS/FNqZMr/OGvIP
 lutwXKrbfKMXerUbA=
X-Received: by 2002:aa7:d7ca:0:b0:6bc:ab23:6fb7 with SMTP id
 4fb4d7f45d1cf-6bd38e51328mr1458895a12.0.1796667657779; Mon, 07 Dec 2026
 10:20:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
 <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
In-Reply-To: <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
From: Stefan Hajnoczi <stefanha@gmail.com>
Date: Mon, 7 Dec 2026 13:20:46 -0500
X-Gm-Features: Aa3M54qhvk2toU52ZLM_wSPCudQ-7BgzkEUJSNDBgTo6i-wjI4dcD8wF3Pfq5jI
Message-ID: <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=stefanha@gmail.com; helo=mail-ed1-x52a.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Peter Maydell <peter.maydell@linaro=
.org> wrote:
>
> On Mon, 7 Dec 2026 at 16:11, Stefan Hajnoczi <stefanha@redhat.com> wrote:
> >
> > On Fri, Dec 04, 2026 at 04:32:56PM +0100, Thomas Huth wrote:
> > > Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > > > Side question that I thought of while doing this: should the code t=
hat
> > > > enables a reentrancy guard take a QOM reference on the device while=
 it
> > > > holds the guard? This timer code, like the AIO code, imposes an
> > > > implicit requirement that the AIO BH or timer callback doesn't
> > > > actually free the device (since it holds a pointer to the
> > > > MemReentrancyGuard across the callback call).  That seems reasonabl=
e,
> > > > but maybe holding a ref would be more bulletproof?
> > > I'd say, let's start small, just with what is done in this patch seri=
es. If
> > > we later get bug reports that we can fix with additional QOM referenc=
es, we
> > > still can add it easily on top since we now have everything properly =
wrapper
> > > in the timer API.
> >
> > Merging this patch potentially introduces a new use-after-free when the
> > MemReentrancyGuard is written after the callback has already deleted th=
e
> > DeviceState. It is not safe to merge this until that issue is solved.
>
> Doing that would be a breach of the API by the callback. I thought
> I had documented this in the API doc comments, but it looks like I
> only put it in the commit message:
>
>     Note that it is OK to write to reentrancy_guard->engaged_in_io even
>     after the callback has returned and potentially might have e.g.
>     deleted a timer, because we are going to require that the guard
>     structure itself remains valid.  The expected guard is the one in the
>     DeviceState struct, and devices shouldn't be deleting themselves in
>     timer callbacks, so this should be OK.  (It's also an implicit
>     requirement for other uses of the reentrancy guard mechanism.)
>
> > One scenario is that a malicious guest arranges for the timer callback
> > to DMA to shpc_write() or PCIe ECAM rp_write_config(). Those functions
> > can call object_unparent() with our DeviceState. When the
> > MemReentrancyGuard is assigned after the callback, that's a
> > use-after-free. I don't have a proof-of-concept but I think this patch
> > series should be designed in a way to rule out this class of bugs.
>
> This entire class of bugs (where a device is persuaded to
> write to the PCI config for itself so that it ejects or resets
> itself) is one that:
>  (a) we don't handle correctly right now, in multiple ways
>  (b) we should fix by having the PCI config writes check the
>      reentrancy-guard and reject the attempted write, rather
>      than trying to individually fix the dozens of problems which
>      you run into if you manage to hot-eject a device from itself
>  (c) we wouldn't have at all if we modelled PCIe correctly, because
>      in real hardware memory transactions from PCI devices can't
>      hit the controller/root port registers AIUI
>
> You can find a patch of mine that has a go at this in
> https://gitlab.com/qemu-project/qemu/-/work_items/4895

I wasn't aware of that bug report. Addressing the issue there makes sense.

> > (By the way, aio_bh_call() needs to be protected too.)
>
> That's the "implicit requirement for other uses of the reentrancy
> guard mechanism" I had in mind. I think AIO BHs also should not
> be deleting the devices that own them (or their reentrancy guards).

They normally don't delete the device, but if we can implement a check
that refuses then that would be a nice layer of defense against
indirect approaches like DMAing to hot unplug registers.

Stefan

