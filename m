Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795924440;
	b=SDAEsEQDFnD972VxmZKNBWcwfSijygd48wF7h81I1cACrwKY4DVtEWrNk+BENORkaupG
	 SeVWJT3SkDpyjP/ZMgZg98m3/50ZHObHzg/cYj9Jn62zMGe1JVGRplK174rUHv0LMisCU
	 dXjl9ukMhwYL4MsiMJY6t8YbIlxngY3I3wo7apGdnH2co7IXpAI8EmgCTPBJgxVIAE7Lj
	 DmenSSEGFA0/KkFu3QwZPaEre0FP0TqHS2MHWBpGgJNV0103Lh1laBEyK27Obteqo6uxu
	 smCLot/J8VrNoN2SQc0bEwFZhF81xrkc2oW1fg/ptVPS4BMbXgMdK0IaMPP4fZZWcsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
	b=E6/fsyHVS0s82ZRoZjmAfod8MvHXwhHNXQKJqiCz4hdpyxw0xpD2ZZeKbo222BoF29On
	 GLr23eo6heqUJPVyFy9ZO2Eb/z5MP+TXlCpYzWxYpYy+/XYjREUigyppUzgt0PvNfTidP
	 uWaUWBFAex7c1DsLDEYYQO5y1uKK3TbAgEcGaiEdddb2WJPq2J9NkxlBzKrj73mni/RZI
	 epYYOnYfJ7zLTazKkvAiHNafXCnZaesocMSMdcdyFbMDdzbzR5ZR4yC2luJt6DMq3esvv
	 Ttnzv/i/DJzdYvvVRZ1szNWe20F/q2ubyiV5HHY/A1MTsIZXuZDpLJ4EL9Exm86CU8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=opr8JQL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWbo3Z4b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2C4606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2C4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=opr8JQL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWbo3Z4b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0GVw02473042
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=G6rXwO+Cvsmxzkql9KXZdFE6
	06rMztFeTGHWyEXDUd4=; b=opr8JQL7DM2MoHs5BO1eJrzC9IyRXvuWVXgvT2qR
	J8rcyb7bcGv9I2qYqbni9cfrW2oyCK2fFG8txHEEn1qgVUl5fh7NtZ6Pqm1hZd8Q
	h402DnywNFusGkGPUq4cD1bebcD9HVLr0yKT/27d6EXVWdxME44gbmQOs8vIjDzB
	b8lkgxvXNvNTrNKX4xvRFn73jcXVSKr5/fGdG0Ju9k/O9EPNvoy1KoNcW/QFDPIL
	NwScQs6gPiRVYJHNAmr4V0BZTWNXM28hTw0HHVDncN3yS6xjqrHWEssCz/1LHbYU
	G7r2zQ3zvZHwiTFceEtInNqugtmSLQ+T2UFkgYa+bV/Ntg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u2819-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 03:53:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dcefso168329376d6.3
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 19:53:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924438; cv=none;
        d=google.com; s=arc-20260327;
        b=HF2XDfpYOhnDPPZg5BKc+2yByn1bvQIugoVMgg5Ewlae16ucpHnWwrgjLdWVGdQDjV
         +FDyxOE0AQQ5K97H0vLUnvfMrO6M+woFSWUyBnOOFrKoo8ofs2iTKhfvufg6Zd6Wf6LF
         pzLQ5He9+j7RS+StSmvv2fo9q290XanSPLXUYXcwaLa+nFdMaDx6oBQgjlWFkJDuft39
         VRV6gmD9B5cWRZNtCiGmrJGxjsR7AAwJ6XeIy9adyN5f7XgQ5JRt4heDhFYqM5gfGc+x
         BWBpJK/i1loE6V6BZW31D9SyaJpRmbhkAXL0QhPCUWjaMe0iVloeyUi6X+KuIHsF8UjQ
         yCPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        fh=9porIXNP6scX8FZ4iuGdkDMkL4wzMPyssHipa+NRe5c=;
        b=EzpUKBKewogTShKbO18qeqRPM3Kv+I1f1Ga/OYtPJVkNaR1vesJfaUcFBrm5CNmdVt
         4I4s9GopjQHW6Y28Ju/lto8m7z1xHgMNpnoYICZHl1TcM2BGRb3UFWkS0YyA8twEK8G9
         oD7IFL/v/2GrbytVB5b/iADI4pBCWPDB74FjVgJ8erL0IkD4at5ebkpEOpopOyeSJNRa
         SA5MMbXJscN9UL9z57OMLkxX1TkSsOGNPyRnXKDez02ReEgeQSKkTe1kgf6Vzp+bwNHw
         OA2Q/I5HNmgNRV9KU1cUJ1GRoy2E5q08f9d4m4SmVbZCX/5Vb2hNQ11d/1wjylh/j8XY
         S+4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795924438; x=1796529238; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=eWbo3Z4bsnj/yn2VQfS8CpaV9b1VQyTNqM5La7xbDjbv76Fj+fI+6SLjhI4exliGeB
         R6krp/EZ7HvftvCcuoDGP7cxma4kiPynzQosSFrDaGXMintSCNlVKELXdPMgCeyra9kY
         cLDDJonjQxmZTYq31hPhakz4UuRFBqMx7Yn2M0nzYgH93OPtZW4ckN9a4eHw+esnxtKv
         obmTBFWcDwZ/nFRRVVpYDUlgSW+yjigrS3M4x5piU/nlNMpcFeLXh2SK9Q7HMX3AX5Tp
         eyud4RhPQI0aeqHzD10KbTO5ewo1uSFNFCrOAzSs9bbji6AI2ewF/BPiUesFG+dsvFt8
         BXKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924438; x=1796529238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=ODqxdJnaKQGe80ojBblJYQQJHqeMkBH6Rg4SeGMce4Di33YVCrEaIcxZilAioayui9
         iD0UZrWZbrEsM3i0xMXnBu1KFmjvWKj1QZWZ0hDUqqyjYdIgTQQTCiA7qCWPenqN3gWa
         mTNgHxr9JuACDGH8oIvJFeOK4aS9PsEVpEH2lH0N6xDIe+l9FOYXwSDuXoQynHKMSVZ1
         I0JOS+zf1GW0BZu4EbEWyhrghfK/tjQilKma0K9wCrgocU1NRfKXP2oGTavVNsq1TBzf
         XWWIHQ2lHVIgZx5yH9Peef/W5fofrP5nyODYXFz4oIWHYqdug9BZwTT14jeqoC0sG/28
         w8Aw==
X-Forwarded-Encrypted: i=1; AL+hErE76js8IG6Q3yYenz50YDP3AEe55TzuUzIThbLi4mT9rRW9QpVeVvUNyT+dpJgUU2hK4ymBX/GkGG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jmiVXvAGMXMFuUhy9JHd1qwIY0ujucEIN3/2TdP4TC0cRwKuo
	iE7I84h6Nj8gQhuDVSfFFaxZKpW2I8arRDaHjhSkvrwrTASMq/UyvifBbl5opCxtP704tHk/+5s
	lbz/Fc8bi00ce6Y175zpqCK7FTUQ0dX58Dnw8/4dvomfBMP3yMTMQhuChsch4r+p/ophyZiJ+/s
	Gl+StorF5Bw1MOs9K/AlEGJFRvITzO1O18SNIGfQ==
X-Gm-Gg: AZFdTZdQHcbSdez+eRIRQ4673EBquLs4w5e4L8vvtYHqKobBQCPsUygjjgne06fgiAV
	vs0+tG0j3BM4zqabFakjTkdNsJ7kfvM1RjCLwp6v5TAmTKGToPeyzaRkrQHcmYBYM/qWI8ye933
	NYKUXzFJSwKFsvQDta1JRaS30lrOtNXCT3XICAjc17VY+nxQB6VzuQKp8h7T2YZgJvJaFAHpKl1
	Ma5NxXxvHkRFLcbxw==
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id 6a1803df08f44-9217a227ccfmr278244096d6.23.1795924437717;
        Sat, 28 Nov 2026 19:53:57 -0800 (PST)
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id
 6a1803df08f44-9217a227ccfmr278243946d6.23.1795924437286; Sat, 28 Nov 2026
 19:53:57 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 09:23:46 +0530
X-Gm-Features: Aa3M54oLW1cl1F3yYWyJip_YFZ_g9jTg2MSslSQ53gNWXMFO94CanDo3C7Q5TiU
Message-ID: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfXygQqbvXQTd/d
 r+KL36YF0qOgFRKAv0N10BGN+itUgEd9KhWInoHA7pcJeJSRputeo+C2ZwnGcP4TDKdPHNDNuOY
 DyTDkrTQLF4psChZ8LMhlGNJ8SZCARNTefpRKISiMQemGi42qxCdM621sAfDGZ8zOExXHfED+/r
 f0xpufSG24vTfW3wP7CfsA8BXTkzTpfhZtehP1MQmkzRyBxLDeF8O2V+W/fM0dCBZfjaYNJBOSA
 tDKhSSQUhrk3yFxOtu9fvEUqQhwJ/ldGdJ6hCDMRjz/s6+kWJJiQAEr+oseODOzPXjlNKsDH+gU
 0yD23Q1FOVIXwD4DGiRZ6ELRb4uuLhhX1f6627BuWtCEpBZGe+x38RZLtvup3SQHhDOiSS9P4I9
 EgqaNtGf7Uq5kAUDj+3AO735VCFkHas2DrkNQA1O8fvzgoZUBzEHA1SwzLyD5Sy1Vg79dSC0Qoj
 FI7TbA70Jh/QE9PzRoA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0ba1d6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=Wqm2jGcPuPds4WAVobwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfX/+3/pXTvOv4p
 68/e0kI+1t/X1gAilMp+OjdOM7G48FNQfCowdoNuv92wdW1eBJI76dJY79tT7ASsrS06kQ/DZzZ
 zxpMXaKTWqcK1sCTJg/EdVJXYtFCIBE=
X-Proofpoint-GUID: Tb9wuEJml7r7AdKMJNOa4BebYuM1F_Oy
X-Proofpoint-ORIG-GUID: Tb9wuEJml7r7AdKMJNOa4BebYuM1F_Oy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1011 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290015

>
>
> +     - Unchanged; it only reports channel ownership.
> +
> +Debugging aids provided by the framework are
> +``lockdep_assert_not_held(&chan->lock)`` in both direct wrappers,
> +``might_sleep()`` in the sleepable wrapper, txdone misuse warnings, and
> +registration-time capability validation.  ``CONFIG_DEBUG_ATOMIC_SLEEP`` and
> +``CONFIG_PROVE_LOCKING`` catch controller bugs that the framework cannot
> +detect statically.
> +
> +The KUnit suite in ``drivers/mailbox/mailbox-sync-test.c`` exercises the

I applied this series but couldn't find this file, is this a typo?

>
> +capability matrix, registration validation, per-call results, multi-CPU
> +concurrency, hardirq context, queued compatibility, and free/rebind.
> --
> 2.43.0
