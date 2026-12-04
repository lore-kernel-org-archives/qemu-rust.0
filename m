Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36A8606A322
	for <qemu-rust@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JLvdHwwF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xZVDZ-0000VS-NC; Fri, 04 Dec 2026 10:29:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVDY-0000VF-Sk
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:29:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVDX-0005VG-5r
 for qemu-rust@nongnu.org; Fri, 04 Dec 2026 10:29:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796398138;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=wEfLvFway90HqwDE96CLMne4iP4uxP2j7mOUYdwH5Lg=;
 b=JLvdHwwFvUNhyu1c0oc8OUXFmAfqWUuCFnP6Of3SUMw06SLliMteBM80k+lTVGDQrS0uKJ
 KA2e74ED7ZmCz2JII5vh00JgTMpWsueYrg7nYPomSAN6HqB1najZyn3BNZ0SRV2FgZlkXz
 fKWSMYAEKF2NUrW6hhO3g+mxMv/9rQc=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-303-SbgCIRo5OAS4cs5lIkeXVA-1; Fri, 4 Dec 2026 15:28:56 +0000
X-MC-Unique: SbgCIRo5OAS4cs5lIkeXVA-1
X-Mimecast-MFC-AGG-ID: SbgCIRo5OAS4cs5lIkeXVA_1796398135
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4a799d93bc3so683438f8f.1
 for <qemu-rust@nongnu.org>; Fri, 04 Dec 2026 07:28:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398135; x=1797002935;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wEfLvFway90HqwDE96CLMne4iP4uxP2j7mOUYdwH5Lg=;
 b=Ql82oEjvUQnXrE+Iz6fYxzpEoI/blZBV9lU4dVhJr3Juq0RcWx2O7qUkuIC4HFD9Nx
 6nYZmnyLiudHvR6ugjrB50eO4coDPB3c17lFIXIOo3WaUQtJWLMikYWK3TskmdSbGsuc
 ZfrqpxdClQwv4c/Cb9MHNFMpogiE+D/G3/ndM+e6INTUkQ4I12EHhzXYrILt+QnkVD9G
 RTzoqe/RbYBGJV7WjWcyGy8QgBSlwzbsSdc6a/v0bm+B5JdKC2YTz1d73ZT/bM1uE3oz
 /cBUqoUso55llnIC6eB7+IrKAhPGUESfoxemqOouTLu1T9N6/QFANdvooSnTYbNV7wnF
 fYyw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7tjndZoufgFAlY8jhex3ugYciwikeiTa9ZGsKiHCRMk6N9FvLSt9gfboydVw8p/ub0iIKNtybjHc=@nongnu.org
X-Gm-Message-State: AB4q+uF5e7rcVjmvAq2enBRDyMBeOwcxHfErkhMWvLae06xmdGFxxFqI
 p61aA6t6zEYrExz1i+SQso/ILBN4GDBc2sNSl/0pgsyie/TR6TVCoqlprl04M+crpL1fWbb5Mb5
 kikpewyeJN6NUbtraXjmhfnvPJ7lOGgl24f/+J13CLrbwPhOoXsS8x/Q=
X-Gm-Gg: AZFdTZeo/M/xlj9hRPodpeDs3c9MiqeGkd5PLsQrXJ4I9LEIJ5qHCPBIw8l/5d+zS1w
 cH8JHf2VF4HMQaq5QDUHqwaOF7BokxtdD0ScTXmiN6pXNDHJzlDApKkzUZ1H0kgfOWUXC56QORX
 RA2bRozU5+lqB+VTziCVPbJhSta0AwLZyibclyyrVneZfxSIvUH86II4CtnGerd87IkmL1Daaxz
 Re1G+cObsnYqVHm9jm7SLtkJFDSPpwrZyxKBpNGu5wzmUuld9HQrb1l+Le7ZeqYwXgCwYInUI9Z
 643r09rSJDlwFIZfdo0dknj8k5BRj3HTy75WktwAuJqs0DmAytu6NyqaPLxd/IGl+iFtFJ4kDgd
 me+jTwDcbO0S6nxC/vaQFx+kME1YXxpTosLHAvIf4PH8=
X-Received: by 2002:a05:6000:1889:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4d1e291e2c4mr5575113f8f.8.1796398135111; 
 Fri, 04 Dec 2026 07:28:55 -0800 (PST)
X-Received: by 2002:a05:6000:1889:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4d1e291e2c4mr5575072f8f.8.1796398134707; 
 Fri, 04 Dec 2026 07:28:54 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm5772633f8f.19.2026.12.04.07.28.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:28:54 -0800 (PST)
Message-ID: <f32b1c62-0e82-47d3-add0-75ebea54edc0@redhat.com>
Date: Fri, 4 Dec 2026 16:28:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] hw/net/pcnet: Use timer_new_ns_guarded()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-7-peter.maydell@linaro.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-7-peter.maydell@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: F26EwgMqA1Ore-RkTb1-wpSgt-M6zmSUz9BPpFAJrpc_1796398135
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> The pcnet device performs DMA from a QEMU timer callback.  To avoid
> the possibility of re-entrancy to the device if the guest arranges
> for this DMA to hit the device's own memory-mapped registers, use
> timer_new_ns_guarded() to enable the reentrancy guard while the timer
> callback is executing.
> 
> Cc: qemu-stable@nongnu.org
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4748
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/net/pcnet.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/net/pcnet.c b/hw/net/pcnet.c
> index 0bd7d4314e7..cdbd5372d87 100644
> --- a/hw/net/pcnet.c
> +++ b/hw/net/pcnet.c
> @@ -1706,7 +1706,9 @@ void pcnet_common_init(DeviceState *dev, PCNetState *s, NetClientInfo *info)
>       int i;
>       uint16_t checksum;
>   
> -    s->poll_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pcnet_poll_timer, s);
> +    s->poll_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
> +                                         pcnet_poll_timer, s,
> +                                         &dev->mem_reentrancy_guard);
>   
>       qemu_macaddr_default_if_unset(&s->conf.macaddr);
>       s->nic = qemu_new_nic(info, &s->conf, object_get_typename(OBJECT(dev)),

Reviewed-by: Thomas Huth <thuth@redhat.com>

