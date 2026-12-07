Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B32606A31D
	for <qemu-rust@archiver.kernel.org>; Mon,  7 Dec 2026 18:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ROswo/bV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xadni-0005Gm-5q; Mon, 07 Dec 2026 13:51:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadnd-0005GK-5D
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 13:50:57 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xadnb-0002bW-D7
 for qemu-rust@nongnu.org; Mon, 07 Dec 2026 13:50:56 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67db23d8892so3526582d50.2
 for <qemu-rust@nongnu.org>; Mon, 07 Dec 2026 10:50:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669448; cv=none;
 d=google.com; s=arc-20260327;
 b=hzF+wx8v4sd46wXKl3kN4Ja2x3pmH1KsGAfvka1yx3GNt4ljiWuRtmhgCuCBMgCfCr
 DAhyWK2dRW/UnzbcN3e4el5j9L6B22vwyJrzVsJlDmxxDhMaeQtDRQBrYOYivMC+RL5Y
 4QiMw084LhkSDZ8wGSEsjV5VeZRjcladuOdkzM6U+UdmDx5HIZehFhJxOmOyGdyvbMTM
 JZ8F8zbvatxRIg/d6/Sc0EW64vBfd9/6lqnJkNoVboZviwuZdNtHhP5DeQ61GZgHHidj
 MN8UXYayW9OVbxJV8D8abAwDWOI488W198uga50eyK1P5NQo9qwpdgrwfG+H6sKUMVvN
 uYfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 fh=ghv8dPjwgd1lAU0u/dUDKN9CNGUztW727OUfl6Kv4cE=;
 b=B71JIzmQi5KcI3qxTUfBwfFlUYsB1v3NdNYtzuwDL0fbQTtWt2aFhs7b5A0E8NzfbQ
 /uS7pMIL1hSSfNvZm6/EkDIKasw6i8tttGuzlNcyexEcevpkS+byouLn02xFVvsAwWa0
 OHfu+gVp8AfEInBRQQRJtj9eimzMia1Yq+NPh+B+mH2o5FNUh8nxUvsQTCVs+cwyz4B6
 m9xyOmPx8p7v5WHHrRs/esU9V7Sr79Ugm/0/pvn3g+4VvKkOtlgqYNbv1DMmumvVHPup
 tlj4H4tTmaepIUQ8xwRIl48FFuHYXHxcfHHOqYmpc0YGve6lDGU/vB/Rk58FCWvsHVO2
 K5kQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796669448; x=1797274248; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 b=ROswo/bVDTXuMcgnlirZoAiMhksvK6PLpLoOimbFY5nyiTxQI6IsvAI8Kac9rZGFrc
 epmehuGHjpQncRc3mcPBZ5Vd9B9OMRUqewJMpVZOCg3mWbcLZGLp5Rnpb5gaSFncxDxy
 uQymhcHkvr2rFhUSW4uqbwJDG95epk6f4IJgFGFG/SiJGbQaemULflIc/6aBazj2h+41
 ZlggKFLpn/H1lAILelDxFdnp0nGNj8zUhZjdOzePkRL8iBfiBJHp4ivdW/3wytDsiRJv
 rpW4d6Jw1jXL5B2ucGKMCwIRON5NBVWhPHfOF9pUaUZhUFzbqK2T9ZpX2zA3I+Y6xh7I
 s1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796669448; x=1797274248;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5Ts7BSdAf3CDLGGvCQE4SJrFLJap7dS62l+X/R2O2q4=;
 b=qC3w9qU1snpDpprd/cIouhCFAdr4a5HKPypnvJPdraC7rJbMKFEhFnWF4VcYJbhyl9
 qIdpfFiGxUOvaxr4Qgq05jf5LxHr9ZEP/OT6hSsAOpl1aHWPfkKUxhGGI+GQDQE7y1XN
 8BTtXp5FocSqrudA6UzdWN5ewlalG5WFOAdghePvCsN+zjnjOt13TVDiYgRVRe42XsCb
 wy8KCyRzqwM2E/ej4qDium/9QywJ4j0oGx05V0qVIeoHiyVu+HEX0iKYyBzlAPU3mLso
 oqfCKUajuwLTp0WKLu+d4HBWOt6n9n2pnw9Ugle9y1hLqTFJsMvvL+9onUoVfcrwK/r9
 OhwA==
X-Forwarded-Encrypted: i=1;
 AL+hErEw8G4Vv/VIrsnkUKy2F1tN5y9EjtovMsfVr18z2AKYYsgGgR1vhxxwotCHt/7S1/1/olUODvCRyKQ=@nongnu.org
X-Gm-Message-State: AB4q+uFoWMCLkhq1gpgbJ6AhCfjv3I/Nbso93WYOnlcP4KNRF174EHnc
 a4YK1TZ/g9nL6Cj6QkDNNLmKgF+o2L3wPcozWO9w1Y0fpJtnXDADYGdpEBOiMwY82X/3q+eq2vp
 ok8FPcuEVzQ7JRSS1z3A3cvpWHWR3tUQrFFfuOtw1wg==
X-Gm-Gg: AZFdTZegZFRWeALC8NZlCp9NUR8xWVnh1jLg7r3hsTvHSDAIzwpUiTsKNim+BRhvXxi
 qiTL+qxtCRb7CTOSibPLAK2mZY9DFqkcayqkP8BVdg/M7myY65Zq9PHsIzk6D81HgOD3f7Ob7RY
 qF1AwT0IVT7vDEpTCMcUVZu3Z0bz+8+bK8ZP2WkEGw1QApu13mP7a6SVwI4iKSCcNEBJROVlmlj
 jsat5B/9v47LNpNeM3KsZlpwJSEMxJR7IKpFPO49dvJFS8mBIGRul8RuCJVgcAirH7FGym1+3aT
 KQJzEUSDAJc3Ob2ubSqgal0bQ2tMc3ojYX/uHRfGfawvXki3IbYffv16LM1KZiI0lAjTPcrdb4t
 oZ4iG9q7vvYW9vKX6GfyIi9gzGPBtkxfl9fiB+dkzvvP+LdoF0cP/QpgbUSC8bw32Bq60UYYaaH
 noH2e7i8YsaRH3ZqmBiN0X
X-Received: by 2002:a05:690e:128d:b0:67c:ba1:b6ab with SMTP id
 956f58d0204a3-67f6a3c32d4mr6477588d50.12.1796669448306; Mon, 07 Dec 2026
 10:50:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
 <20261207161124.GA26765@shajnocz.csb>
 <CAFEAcA91A9mSUaty0KHoKySNE2guhw=71u_od_ADtpJYKC75Kg@mail.gmail.com>
 <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
In-Reply-To: <CAJSP0QWk63Rnmsxbi_f-xskxyB_1tXvEOjgUS-O+28jFTtmcrA@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 18:50:35 +0000
X-Gm-Features: Aa3M54rwC1VCEM0lp4Aa8Jll1S_GfTUQDH_pX_neUJ1QxCrJ5Uy-vJxOUO_TIz0
Message-ID: <CAFEAcA9a8begchCeEpDhQ55ZBNGE0PUK-fvO0nVrQdR9TJc-fw@mail.gmail.com>
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
To: Stefan Hajnoczi <stefanha@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-devel@nongnu.org, 
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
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

On Mon, 7 Dec 2026 at 18:20, Stefan Hajnoczi <stefanha@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Peter Maydell <peter.maydell@lina=
ro.org> wrote:
> > > (By the way, aio_bh_call() needs to be protected too.)
> >
> > That's the "implicit requirement for other uses of the reentrancy
> > guard mechanism" I had in mind. I think AIO BHs also should not
> > be deleting the devices that own them (or their reentrancy guards).
>
> They normally don't delete the device, but if we can implement a check
> that refuses then that would be a nice layer of defense against
> indirect approaches like DMAing to hot unplug registers.

One problem is that there's no equivalent of "take a reference
to prevent the device being unrealized", and we don't define
what you can still validly do with a device that's unrealized
but not yet deleted. So a lot of devices in practice will simply
break as soon as you unrealize them. See also:
https://lore.kernel.org/qemu-devel/CAFEAcA9Ob8CsaufaAZ6jUhrKkxSfCkcig3ciG5L=
K_WCNCi14NA@mail.gmail.com/
Input welcome there on what we ought to define unrealize as doing.

So holding a refcount is good enough for "at least we know the
reentrancy guard won't be actually freed()" but not good enough
for a lot of other things that can happen after the device is
hot-unplugged. Holding a ref does seem like a good idea to help
reduce the damage in case of bugs, though.

thanks
-- PMM

