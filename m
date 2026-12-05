Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED691606A32F
	for <qemu-rust@archiver.kernel.org>; Sat,  5 Dec 2026 09:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zdxwto7T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZmTQ-0003It-3R; Sat, 05 Dec 2026 04:54:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmTP-0003Id-Cz
 for qemu-rust@nongnu.org; Sat, 05 Dec 2026 04:54:31 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmTN-00006i-6w
 for qemu-rust@nongnu.org; Sat, 05 Dec 2026 04:54:30 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso23808875e9.0
 for <qemu-rust@nongnu.org>; Sat, 05 Dec 2026 01:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796464467; x=1797069267; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5/Hg5LYn3U7ejzWrGhVEvs3mLQXqrlA+YaPN6/ffMgY=;
 b=zdxwto7Tlnkp7ZOT+DkUhEDVVr8gM7BPve98vE1gC9WdtNXm9lB6TobvVvAuY0jl2v
 9fG91ZfvFtuRCmvax9cnwJ29ibOFgvTWAVnL4oeNlhFjRYUHQxxugdtQDzJWjk8m938N
 5oXu1y539AbFsn/NYNL5Lr9vAha300VJXjOcg6vxzA6avGlPfFPRWV3pZfOZMPIeX2zV
 iT0+9/Jl2/X5XpoIUTlC2O6WNNpRKymv22AMMWDvtDkwH+LBUFax5WMTepDFCUVEfq+L
 fUuk9H7ja9AUSnNoD/HbBMBC8UJXKOnldc5xLD48AEKpQb6mxcB+SeRXHv5Mcpxkr8Sd
 PwdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796464467; x=1797069267;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5/Hg5LYn3U7ejzWrGhVEvs3mLQXqrlA+YaPN6/ffMgY=;
 b=1pdKeqNzkxD6cIYL6UezekDWWt3CD3SHBbmw0aMxhY46lWKw7+LtH1gPIJbOpyqCdn
 Q+k7kBhJg+Z+cxMcnrgNwJPDuf4BeqvckyjJqlJ1TpXVS1Zdhs6UUNlzo3WW0dGnYdkP
 oQNpg+k0jLSwpVSX9QZyc9Xka44WcRcAhX3XPo0Qd/Yrs4EcxEhV0qfzrwwerrjPUgnD
 Rmcz9KfiNPI7tiNX7gZ7xL3oPEwiLVV0eddId7AAmop+qG9ctpMyA+v1k0J2kAyTSsNc
 Wga0wUBSptNSAYoHrluxO44sNbDSYnRPh2EXTG3lZ5ydKVkx/4NW79DDhkhcO8bNAeez
 D+Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErESdscBBv+12/XfKNtc/bgLabGYBn69U2sPtyNElEhU6ulT7ILKh8k6MqUhM0KqUTXJwSVfzO64Tsw=@nongnu.org
X-Gm-Message-State: APuU4Z/WGZUMiAltp2479g4Ytmp6r4zRboalKOMdY8o0aeWXO5yUbrAr
 qHy2lKpYoulv+kxy9A3xvcS/MMzf0p8t3A7Ksfo5r5oG2wjUjzJiDHp2etkEj6jYUqg=
X-Gm-Gg: AZFdTZdrPUsBWaBR0cnB0FVkpwy+HxLsQrQ6og82k2KihwS67a485CieaOgViMZLI6j
 zMXVH5gy4fHIZn0M7MqRU1wB+Po3miGOjiFuY1YqI+6ySKMmTzFUelMsO+L1AHs27Z+pONyHK7p
 sIwi76USCvDyoOwbA9/RYH6FYtARDUa1m63cur3FGTgt2Ujsl0PsJyli8MH4SkjS85I+6mlVd4f
 M0SwdbANWuIapVTCQDzUz78b+g4UYX+5S681SH3JP81CjRMp21rS2rzgUttpZk6jJBXBi3FQBqg
 VlKRCQRaxImGjQNIVvR8M0lKi4NVIY+NN5rrsBvkeAjaT+W8/kx4GKZelS5Dco9Wp/8936eqxkT
 mgt7StBHcWhGbPEWG3vyTxrkbdhScl71q68ElluaXRM4rgaa9YpIIGkrweHlCNN9TuaskGdj2Ba
 LVCN4aLQHeF8I2oGht40WQBdLsXXI5NAZIH5Xqjy6cnU5fGWiJVCjjO30UHLW1HsH26hN1A4llC
 5rYgf5+fEwQTZR1faomtSO2MfEEQF5OU+L11t4R6Iw/gj5rFXFp4OgbmilEiqeJ+V0Tqwuc3Fnr
 t6ei7kmXeM6Wq5drW9f3r9iK31FDSoWe0g/5VoKOxXhKZZtRajx80mgcqvXIpVH3h6J7RcWmzee
 I20oyZPy94LfPcQdsDE4EY5aAoOS1m6n7phT8u15sGi0cj+3aWiyIGOwT0SorVeBPDiCJTcscdg
 KV5fOaxLXBVcldTJGeM4mFhalTH4hXrYibBCdcKXpe1/g2jYVSFPsrjqYkXtdMyTrioX36
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id
 5b1f17b1804b1-4bbe19f3dbamr122560035e9.14.1796464466864; 
 Sat, 05 Dec 2026 01:54:26 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435dbccsm10839395f8f.47.2026.12.05.01.54.26
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Sat, 05 Dec 2026 01:54:26 -0800 (PST)
Date: Sat, 05 Dec 2026 11:53:58 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Marc-Andr=?UTF-8?B?w6k=?= Lureau <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: Re: [PATCH 6/6] hw/net/pcnet: Use timer_new_ns_guarded()
User-Agent: meli/0.9.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-7-peter.maydell@linaro.org>
In-Reply-To: <20261204131946.2175006-7-peter.maydell@linaro.org>
Message-ID: <tpkgup.1ftj8jmj3vyiz@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32e.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 15:19, Peter Maydell <peter.maydell@linaro.org> wrote:
>The pcnet device performs DMA from a QEMU timer callback.  To avoid
>the possibility of re-entrancy to the device if the guest arranges
>for this DMA to hit the device's own memory-mapped registers, use
>timer_new_ns_guarded() to enable the reentrancy guard while the timer
>callback is executing.
>
>Cc: qemu-stable@nongnu.org
>Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4748
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> hw/net/pcnet.c | 4 +++-
> 1 file changed, 3 insertions(+), 1 deletion(-)
>
>diff --git a/hw/net/pcnet.c b/hw/net/pcnet.c
>index 0bd7d4314e7..cdbd5372d87 100644
>--- a/hw/net/pcnet.c
>+++ b/hw/net/pcnet.c
>@@ -1706,7 +1706,9 @@ void pcnet_common_init(DeviceState *dev, PCNetState *s, NetClientInfo *info)
>     int i;
>     uint16_t checksum;
> 
>-    s->poll_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pcnet_poll_timer, s);
>+    s->poll_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
>+                                         pcnet_poll_timer, s,
>+                                         &dev->mem_reentrancy_guard);
> 
>     qemu_macaddr_default_if_unset(&s->conf.macaddr);
>     s->nic = qemu_new_nic(info, &s->conf, object_get_typename(OBJECT(dev)),
>-- 
>2.43.0
>

