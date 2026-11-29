Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947187;
	b=Rc0AAE6tvqaevDqZI+25xyQyMKBoEO3GYEC9sLij6Lr7ixvJ3L7XtoroBKuyIDOC2LT/
	 zbaZIq8pPQ2Z3/iFY91vAWVbI+CxKAqzs4ptLhE1UX0uUuklV3ueA4m5ssbvDKvZRj7IY
	 m9SeQAPNZHF9QbNcOX0eKvDmsablhvlh6Lbe/HLIxZxjPx99xWxzKHkVB92P0gSwF45+p
	 GgJ7v0jLhhk0DaJqL57BqXHJb/2NnPhqQGbfF8/xnTOmvLKEkpU0rMA7bjdaatGg4YVEx
	 CUYAqbcu1lvWJZZNX4SRfE6jqcyuVNgkGtNGQ/iOWrGVL942CvAmpo4H5ptg3a2AEAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
	b=jPt471r9LZHGww380OBJt/kLoTFFbAEUI7SNOXxuiUJVzT5OGlZ35MPOZje4PW1DnSEK
	 12OZNKUJbLVMkVKfBd7F9u4ljL4DBHLBm/ZkmSikpZcfZ9aeBppKsU+YpJVfr6LBdx9NE
	 OJZKASU+33tuGnUkA8/kksobpeK6UE/Vtx6pVkEOaVAUrqW//SfM9JtqspvJ70AvshI4V
	 JfCneqjOJqAMvby4V6SExlDi1dcqwOqzyF+evbhOwxvNYy01Re2UwywhUct48HnwByI0d
	 2mWOxFS/qMpbnxfNTZ/zx6v6Yhw97E97xkKFB5qR5OPND3+DBrDWa1B3R4izv40Y/Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XYQjhQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwUWHNIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B404606A323
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B404606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XYQjhQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwUWHNIk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4IBZ01155235
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 10:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=; b=V7XYQjhQ70KXEiAN
	pIu1ixs8kHwXNBPGRioQ6xoUUiG9jirXJ0cn43Ra06ZmfwxfqisBPD1h6fSMQ/u8
	n3zqtjIj2lQ34ebX23qZ00hvmGbUWQX13/8qUsyHpNyYUz3iGqUQ+4HyYlaxpOQ2
	YySWeW3yqXonate8AUnUAGw5rgY8k45Qf0Gim0MXEDF8aLtaWMAUMHA1zuEX4lta
	yWejutWqp7s9Ye5UezA1QY8JxXO5Ilh5AFRHRamT3ltDju13VAjMJcY6/8Kle+sv
	zuXgqTtMVhhIwH3qMqQ2eW1Rl5Sb+0Y1z5yf2sbJAPRaAZsB8FJZV84RH3LmEbh1
	tM+1jw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jaj52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 10:13:06 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9213659143bso113290206d6.0
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 02:13:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947185; cv=none;
        d=google.com; s=arc-20260327;
        b=hUh2B/3aYse0KpANyteSvt8SIO9nPF9UfaDu5YdxxHCrZOb8zxkAla4ER419UmCHju
         9fmi0/3rdgsFNUARC83un+1yQtRtYiT5MjLNw6momnmBt0jUHVfkwUxkisW864E5PFGN
         IlaQHGncZ6ra4o01AvxbgmOKcw3ruo3hZ12CrPKdh+F/J16a4p0C0//r9n9vFKBipU6s
         XAxhZu14JlWYua4nl9FjkoErYOKaHdpOn0Y39tzqBu/3bdxqK4FoiYcM0ag0gwunmYp5
         KdX6YEC16JLn4x0POrXprUvpWW1VZi1VX6VJxKYh3OBZCbguT9esH0oKtEdKkEN1+4jr
         MJ5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        fh=jCwfUuRWbu5w4w3TxQTboIrzUqFg4Oaca+eGJiLSllc=;
        b=UGJCnySJVHT33VjKsLNgaIBqSlbtL3sDQ6a8Lg+M29tcKaf4bKt5mgohRHqZg5O5bx
         bcxb3hFBBiCvX97+Z9BJGJht63CWNu9AlWqBoUgUkAHaYW1q5GOE/5JZ4KaQnGElwPqp
         Maae6Nt+cOtFFw5alZLdzvKFk7sxTQ0mtopUaaiBBQqfj3/I//jZ7VDUWlUgInql1U6N
         SvMmKhoG4S80EuoIBvAEpNd4L4tnZfcU0zX7+8AGaD/Rr2dH0nrWYYzn98m4iN1YiKdU
         An7FQtDPVlvlnsldgWVsQFmMXR8SgSyF+KOkPfbZ+NzPbtFl5/MoWPmMqfOsOGnXXV7n
         NxBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795947185; x=1796551985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=XwUWHNIkXch7w19/GNf3oUyZTtZjBoeEia+E7msnqKGDJcfSV1fiApBiYYTKPwNT3A
         D3ZsXowSTaGuIIW3/8asmGFf1i0xjHhg4jnvB+emjdE93pzadboaOI2SNnRtnMz2O3fL
         U9aUiOQuR+fkLOO7JV/o9FqqMsHAlMDbdr//6LCJVYh6FknW0NS3o0ztxjU2GYTa+Of7
         uBP538FuCfGC8v6of26ihgJh7umQa7EpXOWFldZPAfsbb1i8/5mL8Qan7/y3i58th0Mj
         lIRagHCHBSK+qkXgEinzX78pedPZ4uNtUCiybmCJysVZjXYETuW11Qz8V8Vw/twVdJRd
         Tpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947185; x=1796551985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=VXWZXya0nZEBf7Y06mVzws4h9F5GpHjxgz/4fTbMKYWEWsgfG2yzoP8nE2WZWbKbNY
         h7IJySJ848A5tkK1Sbmq13XydtQkONz21l08owOZJ15DFWVBdwIzISPlvUT/HREJFCFq
         7dZoP5n9Wo0FucYkWYUsVwrftDn66S/gl2XCfjXndxxG2ETfQDTl/OPF0O+bJWgI0OOC
         t+C+Wdg22EI6k7z/OViRjawhbNujFQ7Af59dbVCSyUnWfgaQbdKWPSXjUIU71Nq7G0u1
         LhUAl47BVGFdPKMPtxtKvECPIe3PxiNOhq3YRthB2XYG9f9/MtA+AUfB+Unnu5d3/uTF
         krTA==
X-Forwarded-Encrypted: i=1; AL+hErEewg8C+ekpteXLK6jhq5NbXvgvKAEPM3DMOZQ2LfoRWrf4Xj21LVe1k9+PTaemVRJT0I29pL0VCIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bDgg/GOZYQtabbnbC5+Hdo2EH0su53Y21YnemDSkkvjIP8Tgi
	0y67uZssg68s93U09eJO0JDqVw0fi5eeVNGy65NSROHjYfdxpSFJH1sg5o6YWpf7/fSp0PM0DUC
	WsVQMSTlN8IZ/gE0Zgc5IKBKxMnH+Es0OgEI3eLCCimCZmAQbK9luEBc7HCwOs/XTiy1caQ7rbo
	CGyb+KCZY2dK7k8RtZH5rIIdMHLtmHnC0q1/W8FQ==
X-Gm-Gg: AZFdTZeI9rn5nJvOVj4xDlLIOMtpUMJ0NShJ7mXMSdap0Ok8Gv+C7/hdc46OWONWpHx
	dx8W0CX2IWjnHD/vkleXbKz23Ap28uC4MbcmZu6v0fs+0pwY/UcIlC7DIwteMyc33NHuxdepf+j
	lsLXditSdxQVXggeAEaTWlL9E2ucBFpRg4BD5qNwD/xm9uIgh56COGx2ABAzLqnANu2A01qYuz4
	rEdbMO5acRodNT3fw==
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id 6a1803df08f44-92134af59a7mr550414326d6.53.1795947185374;
        Sun, 29 Nov 2026 02:13:05 -0800 (PST)
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id
 6a1803df08f44-92134af59a7mr550414046d6.53.1795947184963; Sun, 29 Nov 2026
 02:13:04 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:42:53 +0530
X-Gm-Features: Aa3M54rYmkgP33p-g3sW3ep-Ljd89SwQQF5X19rMmVy850O2-0FVcbIV__0umtY
Message-ID: <CAFR3w36=8HTCYV6jeX2xqf8nKHC42mQpoFV4sJVa=nXJeF_ncg@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] RISC-V: Use irqsave to prevent interrupt when
 accessing MPXY shared memory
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
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: C46Y-GYeOpWXl94c03fCBsm99650XWpm
X-Proofpoint-GUID: C46Y-GYeOpWXl94c03fCBsm99650XWpm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX59qLwQHSuCWQ
 Yhwkaelgj0uyv7yqaubzJqSwKer+Lz485KaJxZmcKm3fMe40gemCr13dRaQTHTI/QEt+2PKDh/d
 NFAWXCPR0eb8gt5JIB0P7RqBDkSZDyoPzw/FzE8RrKNoFpJJB9ZSVwA/ju5xCUXv34DCQ8/yYhg
 7uemAvdNZO+IPHjxtuA4z60X1YTzBv39SERF9pHhausQvA/gcVsS2QkKt/xz51iW9Y4rqQRJhUM
 ni5lyq260+NE60kd2lWGm/UpzdMcEv/nmmmwphfAXCM6ooGLvsPWctX7EP5o5lGRVSi1pf30j/K
 TIsZ284jcvj1AgVx1P0z60nOFqm84erk9OmByjZW71doJofMBHD3QBta4tIL3aidMrryp81qRhS
 y8+Mb+KZNhynN6pcSwxek2FxhBfeG4qAnDsjVW2XyFNTh1rNvmAIZXAy4pt08PvqJ8L14uISBOC
 IXc3VvhNJfGuyEjhSAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX0ZHSZLPDgect
 dyEK1hIxnJ3pFk5xlN5A3QbqT12EX9Cx8r9JnYp5S7Ip24Ln+rFioTfLS6Js7LomaRLKGOMKzsd
 lfZaB1nnIgShdPoGJ5LqIyw3oV9wNLE=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0bfab2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fttU59HMXKoIahiz73IA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290040

On Mon, Nov 16, 2026 at 10:10=E2=80=AFAM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
>
> Currently, get_cpu()/put_cpu() is used to prevent getting preempted when
> accessing shared memory but an external interrupt can still be taken whic=
h
> may invoke RPMI system IRQ driver potentially corrupting MPXY shared memo=
ry.
>
> To prevent the above, replace get_cpu()/put_cpu() with irq save/restore
> which ensures external interrupt can't corrupt MPXY shared memory.
>
> Co-developed-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>  arch/riscv/kernel/sbi_mpxy.c | 114 +++++++++++++++++------------------
>  1 file changed, 57 insertions(+), 57 deletions(-)
>
> diff --git a/arch/riscv/kernel/sbi_mpxy.c b/arch/riscv/kernel/sbi_mpxy.c
> index 17a2cee21311..99ab3e552da3 100644
> --- a/arch/riscv/kernel/sbi_mpxy.c
> +++ b/arch/riscv/kernel/sbi_mpxy.c
> @@ -6,8 +6,10 @@
>   */
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
