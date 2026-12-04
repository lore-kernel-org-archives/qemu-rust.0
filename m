Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6252D606A322
	for <qemu-rust@archiver.kernel.org>; Fri,  4 Dec 2026 13:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tRG7jHaV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZTCg-0002H5-Dw; Fri, 04 Dec 2026 08:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCe-0002Fj-PV
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 08:19:56 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCc-0004um-As
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 08:19:56 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso9161755e9.0
 for <qemu-rust@nongnu.org>; Fri, 04 Dec 2026 05:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390393; x=1796995193; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mDI0aEPlnFbSUb5y+rDIdkh3gacUUdShJ7JA7o8MRSc=;
 b=tRG7jHaVSiH56y9Rfi8kldezvk8yMBqnTOhLp9Rwbnp47NVZyFZ/P3WfWA5JdPpf/R
 VgvzhJ/yovvlky8+JDpSC7vBponW/SQNCuMf+tmcdpUjoEMhpGKLCROPXm3TtbNy4kku
 V40LnzSk9w+jZIG+PkYzOWu/dXRmtMyVnljMo3iM1IQuR7InwC2yuRG1Fy7xoifNU/rU
 dYLqd4IUzrWSgY1gu9EK2kBdY/OwSIT5CmMwtWslgBhSzVyXk5hLjxyF9OK5JF0FK7RV
 e74AlB0ITZ73APirjfg+2QeXnfSt/yyCzRTtXx4PEOT9D67TYwbfANNaaoS3lnN59ITB
 szxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390393; x=1796995193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mDI0aEPlnFbSUb5y+rDIdkh3gacUUdShJ7JA7o8MRSc=;
 b=nRBOYRjjN6uVBfwHERPWMWA/dLxdyeu9vcy9ASXlIXvmURikDQW9XO/4rcCZRe+pnb
 ryhJXFc3UzUewWUxOb1kkcuFkobZqQyyGVsbtgNj5uEHw0HMh5EhaGVHG07duE1hkwT3
 qDbzFCK+Zj2sqaz9tcGncHrUFSTugysc/kJ/UBmXUtgcEvxNuz1feA3JCL0QzhFsw60O
 c/nMMlL8tlxvF44x0xZuNMMXwaWNx9EDNbYaag6M5E7oOyvI6auK58SRBQa0WJgeqdfX
 WYoapTIshPT6Qmbue/CN0Xp9g9P9ND6hy9Wo5vF24cPhWWYMxsQyvsKuecv0KlRYoyWK
 Tv4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFJplcG41YUH692NaeAm6y+RvUg4jJuoa+W25euBnoZ3Z7MzIdJ7wq3jOUxabSQPonEo0f657/C8nM=@nongnu.org
X-Gm-Message-State: APuU4Z99iGvtrtYcdnwoa2X/awfa0k7Lj+co2GgzUr65HteUV1cTvmFI
 rbe3pTVl6TMcsadGde5TNoKm9rkO/kN3T8bGos/iLyN/xhl4fPniVzdku8oXFRXA6nE=
X-Gm-Gg: AZFdTZem/XzQ26zLuwiSSUERfU4XM1NJYefn+zKdDXetczQ1YEmimROFq4vlBjBxTGK
 6GhEAypijf09ptxm6cOtRqhQMfu9ACqxKpTBLjnlK461yRwm+rAJeaJm8eMlDmO5GpOm2b1vanT
 9t7bifyrClJs+pEjTT5nqeoH6PI+0UuX6GwexzIxKGNbJq4Ca50BIMV8eX06apaJfBrddljryfv
 ENH8jCEU41/b7hv1kE6OB1txUMTDBN0nQtYj4bPvm8GZf6Oi/o/9Du9WGqKL0/zRReJN1WkPgw7
 9U5a2+BFrKkIvoSQSkwCU4xsJzPeMsLBP6MtiMXcEerPTcciCI5L37Yj4nYJeUZ1IE4Zw3BF8vp
 759oQbZwcKniih4uBRTYnKD/HazohIeovW2oXJfx5TDV6S4rcWffbzqs1xrMnZI5UlUPh/Pjk2c
 mZDhw7m/g260XkMFeFaahPGGJI7rWRwxI3TYu977NO4ANxKMB5JXp0028DNqIhgy9gc0w5aWdoR
 TzXg2wD0YEotTsYe5pUmAcGfgI88wPIEOaKpLMDj6Yx9kTz6vzhAQ73oTHxzuxI16uxwHtSV3FB
 ZUD/L5qKArZn2Bll4g8qIfe15fE888bfAIDAjvQn4hrexuE9lQQYUg3FfW76pO8pDRuRHzOT3sT
 Y3HJ7jLavhbMIwolbF8XlIJlrtYHEym4Q4Qo6tPxiKaSf7usCrqnlzIo=
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id
 5b1f17b1804b1-4bbeb8b930emr41399685e9.18.1796390392806; 
 Fri, 04 Dec 2026 05:19:52 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:52 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 5/6] hw/usb/hcd-xhci: Use timer reentrancy-guard API
Date: Fri,  4 Dec 2026 13:19:45 +0000
Message-ID: <20261204131946.2175006-6-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In commit f91b0544fe1 ("hw/usb/hcd-xhci: Set reentrancy guard in
timer functions") we manually applied a reentrancy guard in the
xhci_mfwrap_timer() and xhci_ep_kick_timer() timer callback
functions.  Now that the timer API supports automatically applying a
guard when it calls a callback, use that instead.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/usb/hcd-xhci.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index aac7f6788e0..a9f7d1abbbe 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -456,15 +456,9 @@ static void xhci_mfwrap_timer(void *opaque)
 {
     XHCIState *xhci = opaque;
     XHCIEvent wrap = { ER_MFINDEX_WRAP, CC_SUCCESS };
-    MemReentrancyGuard *guard = &xhci->parent.mem_reentrancy_guard;
-
-    assert(!guard->engaged_in_io);
-    guard->engaged_in_io = true;
 
     xhci_event(xhci, &wrap, 0);
     xhci_mfwrap_update(xhci);
-
-    guard->engaged_in_io = false;
 }
 
 static void xhci_die(XHCIState *xhci)
@@ -1110,14 +1104,8 @@ static void xhci_set_ep_state(XHCIState *xhci, XHCIEPContext *epctx,
 static void xhci_ep_kick_timer(void *opaque)
 {
     XHCIEPContext *epctx = opaque;
-    MemReentrancyGuard *guard = &epctx->xhci->parent.mem_reentrancy_guard;
-
-    assert(!guard->engaged_in_io);
-    guard->engaged_in_io = true;
 
     xhci_kick_epctx(epctx, 0);
-
-    guard->engaged_in_io = false;
 }
 
 static XHCIEPContext *xhci_alloc_epctx(XHCIState *xhci,
@@ -1132,7 +1120,9 @@ static XHCIEPContext *xhci_alloc_epctx(XHCIState *xhci,
     epctx->epid = epid;
 
     QTAILQ_INIT(&epctx->transfers);
-    epctx->kick_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, xhci_ep_kick_timer, epctx);
+    epctx->kick_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
+                                             xhci_ep_kick_timer, epctx,
+                                             &xhci->parent.mem_reentrancy_guard);
 
     return epctx;
 }
@@ -3477,7 +3467,9 @@ static void usb_xhci_realize(DeviceState *dev, Error **errp)
     }
 
     usb_xhci_init(xhci);
-    xhci->mfwrap_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, xhci_mfwrap_timer, xhci);
+    xhci->mfwrap_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
+                                              xhci_mfwrap_timer, xhci,
+                                              &xhci->parent.mem_reentrancy_guard);
 
     memory_region_init(&xhci->mem, OBJECT(dev), "xhci", XHCI_LEN_REGS);
     memory_region_init_io(&xhci->mem_cap, OBJECT(dev), &xhci_cap_ops, xhci,
-- 
2.43.0


