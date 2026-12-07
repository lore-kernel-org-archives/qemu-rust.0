Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB03C606A31D
	for <qemu-rust@archiver.kernel.org>; Mon,  7 Dec 2026 16:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qF4Xv+fZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xabVe-0003wL-BT; Mon, 07 Dec 2026 11:24:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabVd-0003w0-HI
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 11:24:13 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabVb-0000AJ-Ks
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 11:24:13 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4efdc8c20so20120427b3.1
 for <qemu-rust@nongnu.org>; Mon, 07 Dec 2026 08:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660650; cv=none;
 d=google.com; s=arc-20260327;
 b=PzzvrBtMrryUlmFniWbhWWi2qNk9NDWLX3wzXB2UoAd0JjPO95HK08fgXOJp1MFDQR
 nFBLO/WyObwUdS1QhERqe1bCWeLjpFECdk/Cc9uOEBp/OVRghyaCfRUjgLBuoexHTB9o
 xDtzsOt63JZMNUXsdO2B3lGN/qbJZcLT2JYTjKvfdK1G7UFYYqK3/ezT77IlaZq0s6IG
 PiNeTSWazYIg1nLOCsrnK4PHIoyn9BXDYI37l7Tvpd+J5oGj1SxjbgvX1gUta4T5OJLf
 5OaLJJz443p6F3Yo9eoGaJFghvNttcjQIGn9iYLr78jopQYdY83iUUJD3t0HveabWn5S
 DIDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 fh=GwFGvaPwccCR7bNyOMRUpcgl3iWerARpngDuhW74iVg=;
 b=dn/sT9fR7kVOlOVzhiAkbRfCBpHVexghv6IRyQScGecrlBCVOyS687WMSCbAJk765g
 /2YA8/AG6RiOfRwIrhE8uh+W0LBEOPg3XZZgC/Q8n8yM8UnQCYBC+nmrcUkQfCz5dIoq
 K551xB9DkW6BykVFCtNt+5Uro/z8dTl58hR9tIw5398HfxBWiDZCbHBvPspAn9yQZ3al
 He8DGQ2B9Xl5fCzv2Ahj6fDwMH6we5HWcxzU+rcV7m4EDFtWIlAlqvihyh5d/nmlRbPN
 IkD9phhmsgpjOblYgCszgEuUwTG4RaSb/Ahj3qpc1JYYHzTeFSPM5EIv7FIcegQxbWYC
 U57g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796660650; x=1797265450; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 b=qF4Xv+fZeXIc2mkz2kAV+rUSGk5DdO8AgvkNhU/lP91m6801qLwlo+o08so8ZxxWGl
 adXiEss2XH8eIngEcgOPYcAClcCUHXvvpqIGZsUWGS1z9qdxlc3RgTKLUCCFZpbenhht
 VWHObewiSE9ttXG7YcB/tvJaZB28kVs3LRQoDdYp8tj/+gh7M2Zl39AbJkzh4PnCi87e
 zp0UtPdQ95xUASv8ijIk0iTkZdLx8XuveuHAuT1xTK9B6Bg59Va0IGzkSWLG7Xk//eoa
 CYe1a4+Q8OGwZpR35qlk597ieZ+5Iqqv6C2F5HXNVQAQpSLC7swceEmx90FJjFx/FreR
 EEag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660650; x=1797265450;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jRDwVRfYN8ki4JyeaCmsSlJ8FI4Vv/nNtHkxjV12jBk=;
 b=Ne4UN1mvsWsDDKy3P0x8t36cr+18UF861JxbKwCTKZQjxMzb0WNqFdyWvZPCz98b1h
 uTV88dugre9UE/eSB+xd6EvT3oADwy+epRqs/h5ma2Fye05xQkxC8MxBkRJBPxKMCccU
 CeyBjZwydMA74o618+c+rb3fsvP2zgiua79y0Nrc7jBPegUikZtvQsk1OA6GcH1Mm0RE
 xxutOb0rmase/gwDo3f/8BqtN8bzcxEsmDATaCvQcCFnw3oo+mX38XK2HyGc9Wty/MN6
 FY+aMsI6+BMMwNduIElKEXnEEsahjrqiKorkBmxMt9bvGDYMbU+i1slHQv7HHd0UTt84
 wZyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsSEswdwKVn6GH7W54wt0t1nmsXCe9TwgUpWIzse6KPWpi+/uHiqb9T1cJQ1OHqiIK0yZ9wNMY9wU=@nongnu.org
X-Gm-Message-State: AB4q+uHZgq9L2kZT98DYjNg1I3cxZUlL0CxfzVWMy3bwicvkrmXa5+Hc
 pHlC7zwBmZUQRg9nM4uuaMnxohEDp7cEvPrr+40C66bMIDCTHq//S/RJMvfISMlZjggdn5/55+o
 piwCtjBfQtEGt9251if6OSJpxj/2it0Ib9yw7212dtA==
X-Gm-Gg: AZFdTZfCYMRLrjBAUDyUXhH56n5gyztW+AebS1qzUDcyVvPKABLvU3mZZP8xCzqvzOw
 FhreUHyXc7in3awigcwO4cLKN58UXvpozZ9aVHTkFtZ3UYh//pctYISi/nlUTDzJEQ5wXBRYvom
 XP1x7v3HqVuPkU6SC8ltWf2sSBxnrJheRwsPAHnLnraYDRiskvisWe8N3/FNnFPA3oVB0MnaBOq
 JYZzCgNqNgJfI7ayDesS5aFf32pJf97KgjXzxBY6HU5J6yOnKeblpwMbw/8VshdJseoh1ZakUXk
 xD4ZZWuW4olc9jxfYe+nl52aD889oFedvwoihVrCgy4aW4bfm5O3t4HwGGBv9fou8UcGuWNCiSb
 IBwicHHTsbVF41Ni4MYKn5qW/2qY1s5kjTXuC1KD8iOzLHY7PZGqh8cODDQD/eRCHaBafLeeJMw
 1xQsVatQ2yClwTdXwYshzd8w==
X-Received: by 2002:a05:690c:4ca5:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b660d90ec5mr54708057b3.48.1796660650106; Mon, 07 Dec 2026
 08:24:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
In-Reply-To: <20261207161124.GA26765@shajnocz.csb>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:23:58 +0000
X-Gm-Features: Aa3M54oeXh9KHrGOFJbl_GDKRczd1pgux6aYs8LS03rqht_dbtC9b1djZj3uU8U
Message-ID: <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Thomas Huth <thuth@redhat.com>, qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 16:11, Stefan Hajnoczi <stefanha@redhat.com> wrote:
>
> On Fri, Dec 04, 2026 at 04:32:56PM +0100, Thomas Huth wrote:
> > Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > > Side question that I thought of while doing this: should the code that
> > > enables a reentrancy guard take a QOM reference on the device while it
> > > holds the guard? This timer code, like the AIO code, imposes an
> > > implicit requirement that the AIO BH or timer callback doesn't
> > > actually free the device (since it holds a pointer to the
> > > MemReentrancyGuard across the callback call).  That seems reasonable,
> > > but maybe holding a ref would be more bulletproof?
> > I'd say, let's start small, just with what is done in this patch series. If
> > we later get bug reports that we can fix with additional QOM references, we
> > still can add it easily on top since we now have everything properly wrapper
> > in the timer API.
>
> Merging this patch potentially introduces a new use-after-free when the
> MemReentrancyGuard is written after the callback has already deleted the
> DeviceState. It is not safe to merge this until that issue is solved.

Doing that would be a breach of the API by the callback. I thought
I had documented this in the API doc comments, but it looks like I
only put it in the commit message:

    Note that it is OK to write to reentrancy_guard->engaged_in_io even
    after the callback has returned and potentially might have e.g.
    deleted a timer, because we are going to require that the guard
    structure itself remains valid.  The expected guard is the one in the
    DeviceState struct, and devices shouldn't be deleting themselves in
    timer callbacks, so this should be OK.  (It's also an implicit
    requirement for other uses of the reentrancy guard mechanism.)

> One scenario is that a malicious guest arranges for the timer callback
> to DMA to shpc_write() or PCIe ECAM rp_write_config(). Those functions
> can call object_unparent() with our DeviceState. When the
> MemReentrancyGuard is assigned after the callback, that's a
> use-after-free. I don't have a proof-of-concept but I think this patch
> series should be designed in a way to rule out this class of bugs.

This entire class of bugs (where a device is persuaded to
write to the PCI config for itself so that it ejects or resets
itself) is one that:
 (a) we don't handle correctly right now, in multiple ways
 (b) we should fix by having the PCI config writes check the
     reentrancy-guard and reject the attempted write, rather
     than trying to individually fix the dozens of problems which
     you run into if you manage to hot-eject a device from itself
 (c) we wouldn't have at all if we modelled PCIe correctly, because
     in real hardware memory transactions from PCI devices can't
     hit the controller/root port registers AIUI

You can find a patch of mine that has a go at this in
https://gitlab.com/qemu-project/qemu/-/work_items/4895

> (By the way, aio_bh_call() needs to be protected too.)

That's the "implicit requirement for other uses of the reentrancy
guard mechanism" I had in mind. I think AIO BHs also should not
be deleting the devices that own them (or their reentrancy guards).

thanks
-- PMM

