Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A78606A31D
	for <qemu-rust@archiver.kernel.org>; Tue,  8 Dec 2026 08:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3ikcffU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MpRTj/Dz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-rust-bounces@nongnu.org>)
	id 1xaqBs-0001RV-Mo; Tue, 08 Dec 2026 03:04:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaqBq-0001RD-WE
 for qemu-rust@nongnu.org; Tue, 08 Dec 2026 03:04:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaqBp-00059y-4Z
 for qemu-rust@nongnu.org; Tue, 08 Dec 2026 03:04:46 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B87pMEp2449877
 for <qemu-rust@nongnu.org>; Tue, 8 Dec 2026 08:04:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=; b=F3ikcffUXjndBY+T
 wgQSgNcV+QbpKjQ9KxUNrsQOUposT5s3Xwpt+bQkXYuk48MOr0fHkz8Hdy52QuIq
 bqFIuB6m2x7ERflJmIn/TXnxQ3bQftaz1HTT3VKvJqigLdMnpWH5Z+wKCOAl4KpJ
 7YAToL03XezaqslCx/W0wmaOQ8Ru4OGzD5/AS1jtqgdMWhMViNPZJ6WThk6m7Wo6
 XiN8ISiwElXl/NCsMtQB1iGcpvWAJHi3ar/4x0/vWn8lVhV9EOHUcuoLBopSobuK
 jB3EWOgm3JoRy3+Ssoldvxy1CJik0zipu7384OUE3xMlE0Cte2TJLrqAq0JKIxHp
 0Nb7UQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv681w0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-rust@nongnu.org>; Tue, 08 Dec 2026 08:04:41 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7cc4149b885so3264689137.2
 for <qemu-rust@nongnu.org>; Tue, 08 Dec 2026 00:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796717020; x=1797321820; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=;
 b=MpRTj/Dz4uneOp27wuMIZuRoknmD265A2VxVDeHIlF9bfDQyri+vF4WdFIwCO+uLRb
 nl2M6NrQnZqsA6qdXS5jnVRwRQGjwz4SCdSg4yQZS7i/sE5PC7KInWXI/E5S7CDvAQEw
 3oVlG8fbXU8Vws60gp0M1CXrsIWsMryby3RMPoIJJWkY0RN3ZIveU5DR6WHgdq0t8gqs
 QiRMnazGu/Rg0WLAy7R93lNoCtuwwstIBBT43Qm9KuBMumLpoXKATQtLFEso4EJccOjn
 Mq9tXBpNt6LL4m4CCeTb2wkFnBSSSAzswfWc8QVVaqGwthV2zZUUtUn9dEtBU54DPqlw
 xSYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796717020; x=1797321820;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=;
 b=U/mAy5awMvu6gj8LrsIf0KDbYCOFegt9csi9q+hs06WNnxgAPV7kqjDfD2fjvC4EiG
 FTrGV5nhws3QfMCyn+SbL6mB0Evryf+NiROeblaHPeMmtrpzuzlb7aYqbcx/4Ff80ak8
 MYJSmf9CkTV7iB/Y/DHeKd1qOrfS9jP2w2akqvNhvfxvmk66/+d8ViA1FyiwZIwJGYcE
 oB2IZDaX0VDjQTHfYCXVdxp5bEhYIUUmCUoj43YxCNwGH0r/7ET2GmZeKhfVqbLJ4vZx
 ZsEH67OMdPzszqCK5Iimt7sBk+pcWeKJ9DKxYBuIbh0c6QFR9OSU8MP5HJcLDRpOpHnK
 v7oA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZtrRgPjOZD1gwcxNaFdnpRqW61Q9cn9zD3x5uoz7YBcGzWti7yQgO7isL4Bu6VCkqUazcIPH5470=@nongnu.org
X-Gm-Message-State: AB4q+uHoDApXJMj1wLT3HEl1z4mYrkiGk037wvAqQIFX8vWc+fu2w/Dq
 1l7b1iBvwPa5bpHrmHbngKQR+pJlUIN/PdHM0IgMIbvWA70eVH2NgRZzDbi5m4XGMOQAsViVXhR
 wtDE5QV1A8V5HLS16tK0eI0jgMl2/h/t8pAmiBTNBlZzqy6jM3gqwyaT0
X-Gm-Gg: AZFdTZdB9LN8ZSR8YvYrGpZDIT4y/4iWklVkzu58h4XdCtflJ4N2zoFjU7DBuTDznDn
 XezgxYhF1b7jHuLkFlRNOzzzyuvMDrBeVUUNSbZV8DFLteeGKaPSh64I2rU38NGxYh3D/WD+gb5
 SYbMVeSjv0t0Jg1vnCo8JMeSsuStVmVrE4wrHzhQiXHdElt6n0O6xB+STIfRHec7YDA2Cq2bGKF
 YnuAzWh2RIfPqsNDOqDJ1YgU+q5XX8oa7SgxB7CNImdkP0rGBsmHH3f6NVbLJYzFDLsNARIHIWv
 yD/KVD68c6ekp1UIYFUSz7mPwsSJsHIklS5oRYUvafNGtGkij8IYYUFJuBxsY0U7RDxDgVKylZj
 4UKgmSoSVetz90PPkl0sPG1+ysyCX1zSV+TZGRp7ogmtV2dsTzUU7nnU70RHC7JqRw7OGWW+Muy
 iUs6+/pA==
X-Received: by 2002:a05:6102:6b01:b0:7db:320c:653d with SMTP id
 ada2fe7eead31-7db320c6d06mr1606626137.30.1796717019611; 
 Tue, 08 Dec 2026 00:03:39 -0800 (PST)
X-Received: by 2002:a05:6102:6b01:b0:7db:320c:653d with SMTP id
 ada2fe7eead31-7db320c6d06mr1606615137.30.1796717019191; 
 Tue, 08 Dec 2026 00:03:39 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm27127058f8f.14.2026.12.08.00.03.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:03:38 -0800 (PST)
Message-ID: <a8baafb3-597e-48b9-b860-1194853e6ba6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 09:03:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] util/qemu-timer: Make timerlist_run_timers() file
 local
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-2-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204131946.2175006-2-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: n5tERvIK1EbuPnMBvi9g1oIuPAhkSgR3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfXy/X0dWhy4PKJ
 SxHQoCrIQYFT/KG8iVbG/1ZuR1/oZ2eKG+Qqtrz1z8QcyDDnE6XI+iAPlYEvTQWJRPTX2Er4ni5
 R65L073oYEtfC+7k7rcxKGjMHG5zC7I=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17ba19 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=-_S_dl5oyfadgauEjEUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfX3OyYtQwrQVdw
 1Ju24SU0l4Ccw5vtnz9wEgYFEC1Q3uWubaudPsHhDHBZlyp+yjH4wNMZPPMkOZ8jwbQ3Mkt4Oc7
 I5kKped2RDeoszxWgubrwXEj6lbebbZpGr1IBZTBL0ecN+LpvlSTwn6sVPHksiLaFOLnFPSj6CS
 lrpSGWaehpBYU06h/AssSj5PEq4A3Y6DgjqxfDNJ3zb0GQfdWToD/TOzJQOkC14aZgxL+hfOqzb
 lNTG38Yv7ntU/Ca8sGM/xidbat5tC2jUJv7VJrwWIu0QEHrZ+wnToN9GHlDZ9paY28gcW2KfGVM
 yY3t8pHgLDmybx7suvCI138vLhbfOoVWqEae0go0tbEMidlEsFjaZwp8//FTFnn80ESM8gTJpRl
 T+FqvXQHVdqVvoc8x+nvJhYFUk2EbV2uSI41FArdWL2aGfsbAK/L6GmAph59++0aQ2Kir+Z1aHz
 X5a/WC3ThG80L++rDzA==
X-Proofpoint-GUID: n5tERvIK1EbuPnMBvi9g1oIuPAhkSgR3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080027
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4/12/26 14:19, Peter Maydell wrote:
> The timerlist_run_timers() function is called only from other
> functions in qemu-timer.c, so it doesn't need to be global.  Make it
> file-local instead.
> 
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/qemu/timer.h | 10 ----------
>   util/qemu-timer.c    | 10 +++++++++-
>   2 files changed, 9 insertions(+), 11 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

