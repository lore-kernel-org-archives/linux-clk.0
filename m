Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996076;
	b=drP1ewB8/n32rurgC9Mv/JJCIN/JJPtPOQ8AtOA/gUoc3RS1ySK7jQc8jpizyw+nE651
	 4muN/FwXo90Mr4MZTCtZvEWGmbCfXFFvaI4HbdMegyyNd2C7OX0mzXe+pg1Wway9pDtIx
	 WbH2Jevk/HO75rHx7EBTGGXJf2ZznBz8yuH/cJJNZpDda6TcDY2P5Xk5Xr0CPDy9xckI4
	 kc8cw0148xNaQE9vPFGznVh2RX5lI5qbW19DIJViS+QO1o+v2jWKTR9iT2srltndnM+mG
	 T/AQb6MI3+FuhPBJTvpuTZltCQA7TkhZUV+e9nKFK1bSv4UU+RwPx3PYxyuxkbqAiNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
	b=1iLinfuzWXGH198AmqcXBsmvaPkRB0PiZlq96pehbdJTpbUcvWwCNdyyHXV31J9nTU61
	 9a/9AF+wvJU/KZnPzLotpQDqup3KTHsHFEvsFdfB7QLK5na7PnW8M772PTSZUe3Jl6JPv
	 0h7I2gzjb3MWn7zvlTZXXsjyekRbSS9bELf2B3NiIUIenb7QdXGVIhO2vUvpqf+IcgVjL
	 M62ZgdHGlJhvGM9hjyq0tAE9fl/2E1+kW+Qni1hbwMkFWZ1gZAjCtAjT8ct+euqJa5sxu
	 a7rZOfnTX1keFKv+1zfwgAUrhvhRm6xkbiwL4uuRwz5Fo2PsEjIUnd446PwGUAmL00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QuIfPs2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTwsqbvN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688FE606A325
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 23:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QuIfPs2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTwsqbvN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLWjA2262770
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 23:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=; b=QuIfPs2RiarRZkUv
	wa3POAuRWOamv04TWlmShMR8hpYQQOJijFWL6c0g6SzVlUepBQirsCdfirSkjphI
	TiD4+tzwbZUQBONNfAvYC+970x5cjMyAB4yllBrcBLio5L5O9RQSc1DiugeYbJiO
	04AonyZ5/HFaki/t7KNler27nKBglPazupBUzHBC6dvM/YWdmgnuBqhgHhekRHxx
	nOJOEZQExpJTMZe+qLD+o7VTBM2zC3bGVdMsCG71gGj1nwZWsZTRM92CbOoOFXDQ
	cEEdRTk+Yi2d4B06erYE6KNNETolJziyRngJeLYzJzzxuV+hgdsGkEZk/ppqFss0
	toW23g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skygd7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 23:47:54 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efa9aea3c0so130709345ad.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 15:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795996073; x=1796600873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=fTwsqbvNWzHrX7ryfAAgqExiZ/aIthp1vHeAUzrsLeZLZ7zd55UhdE8mBZEo9FnAB5
         vhGp1wbjHA0tFGaZDuhOt+UoUDieDZmZwsFnSUoTg5L/eerhUB6C2L39sVFw+wfVaCGH
         y0I9T5JZL/qKlgeMWHRHmkat8WjuCeomF9dsO1QoGqY/DuxpffpGSO7Yp9zSKV3+U/me
         eGaWfRxCdKn6WOVL7kFrs5+PpWpZ2cMKATqFd9baZnqFZ44uqSkZZ0zWdTnWmWVFCvJ/
         A/fhrj7tMYb11bt65PkDUkZ+096x39ANLuzUKWdRUXswUEnSGJL+38VPnhdt/j9D55/0
         cm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996073; x=1796600873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=P4Zl/T8VH8PKpXL5/1o8mGBqamHDkyh1fSOSeff2uOPpmxO7bCiWF8IQsdqjqCCj6T
         yWPl7h/9uuKIQRnmEgw2tYiFOk69Pt2jqEFifDLLt28ckM4PXefJtfdfZbtuFDZ6umqT
         NbV4K3aFoe6Yg82M72IB7QUl4Bf4oJp8sr2fzsXAaITdvIUhDWX2CYZ7u2jtqst3llBM
         Sa373DRhiW1qlsPZvZgEUiJxT2im3eAUdh4VtgtP6OX3Dex893sva31rakQ9YRXLOvUD
         T0yqIqGiPER0WVp8V45ocGLEEFruYhBGk6LBzUDg7Rs69Xt6jLo9fjzisK1ouhmktWDN
         6s9g==
X-Forwarded-Encrypted: i=1; AL+hErG/KrWtuDIxh3loZuT97PRO78Ftldaf0xTy8MXxeEa4AVkpn5kw+bvE1CVKZ2XVbxLI5cu3g+1Hd1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xP18tEX5heQ+F9FuOtEbxYkYk+UHklEHGBkSxGaPVOuYp9ufS
	1iGRndtCNoiaq8UfJwmDIbhS0bY0TOapS1Ac0JytmHAhQmgmKcPWCo+OZ9gToV2YN+I3Pfi+EIX
	82YFRKx1tr5eBw7RvZ6jzG08j1jIft3dcvQ3dI7Z7CBFFWvEYMld+Y3hQtXf/TQ==
X-Gm-Gg: AZFdTZcojy3QxqhLURsab+YRr2wB4QNfJrEbm5a4g9cLROYdcMcaz9b5d6auL/kTw7b
	Rv1hrAUU6kDpA5i1UL5FFV3lma7FyRUWN2QKJgretdAZLKUKEX+NfCjW+Ocz41bKIQCAdTJmgki
	lGTKoFoFZCLJu8u+O5NYna3l3+D97tHtsWvPG09q829wEpyk579sOBDFhrWHqhL5oVHYtzzoC4z
	FIHhYBwPfMrroODrROHSL/xYcD0fNIliUgjRm1l9fOveWSbTl2lbsFMg/Sf9loNSCmmuzhdMOaH
	62TSY9APko8m1TZon/GezDKaz8l7u3otsS+ifERVWOvse7+PqQe5iaqLIhk2YneqXeMnpy2L6se
	sVGdYFbNP9xDhhBda2xWQWvzHKgr0gzIrSU6xZRfUbrFHyVEv64GjVUhtIiBYFw/+9e/51WZbDn
	DDs3Ir
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758575ad.48.1795996073168;
        Sun, 29 Nov 2026 15:47:53 -0800 (PST)
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758515ad.48.1795996072740;
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f102fc4sm155233675ad.43.2026.11.29.15.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Message-ID: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:44 +1100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to
 arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfX7kKuv5mugTAQ
 bJonfsOrxFmrFUuZtDlVNMfoAJ5s9PxxtchbS5L9a3E31kQDgmHUQJhEKGi8BsL+R4byy3+iTxt
 nfwSQCZRrtzrBGq9gzxQCHM2f5bh0N8WoeDR4O1movJwXVz9efSlNiaD/WOLB0JXn01qTHGoEfS
 JmhSfAf1QCJIZitegzsMu4M+c3651atYAzN2kGK8B3Htf9r1YcKythAE7C3gxXgSMkx+riDG3aa
 j+Gtk6FQq1HEe+HRIUHCU0bOvflC+ni91Kt/LfhtrJTf9wkPluFz2zVoojFCyHFE9lxrBrZY6J7
 Lyf2elolxwwXNFoYycRo2xJ4V1nzFuIu2tCzeAsAXVTsRyZYvX6O9aAVWQhdnKokte6U99aoi/p
 NJyhCqi6dzKxVgVK6kmzrctBXuh4l9x1O6ZyTTk/tcSZ39dQMaxwXK1tGEkq+53gOPgRqu+vzwk
 oo2bARjTEn0xYwZ0Skg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfX6Sgv4nvGs35g
 8kJ338QIusFjA6HPZ6A90PQpaj3U3ICoAdTWwlEjtvm4P44zra4H7lpbDibbFOOu5mfjw7VW6ms
 ddTrQKfBSSAUGnSrgwLoeSexUU5Z00Q=
X-Proofpoint-ORIG-GUID: 1PzN8_HA72AP0Qgocnwa40hG5kBXPouH
X-Proofpoint-GUID: 1PzN8_HA72AP0Qgocnwa40hG5kBXPouH
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0cb9aa cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=mc6QGLX8JdStxm3ip0gA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1011 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290094

Hi Anup,

On 11/16/2026 3:00 PM, Anup Patel wrote:
> +int sbi_mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
> +				    void *tx, unsigned long tx_len,
> +				    void *rx, unsigned long max_rx_len,
> +				    unsigned long *rx_len)
> +{
> +	struct mpxy_local *mpxy = this_cpu_ptr(&mpxy_local);
> +	unsigned long rx_bytes;
> +	struct sbiret sret;
> +
> +	if (!mpxy->shmem_active)
> +		return -ENODEV;
> +	if (!tx && tx_len)
> +		return -EINVAL;
> +
> +	get_cpu();
> +
> +	/* Message protocols allowed to have no data in messages */
> +	if (tx_len)
> +		memcpy(mpxy->shmem, tx, tx_len);

Before this patch, both send helpers were private to the mailbox driver.
Their caller, mpxy_mbox_send_rpmi_data(), checks request_len against
mchan->max_xfer_len. That limit is the smaller of the MPXY shared-memory
size and the channel's maximum message length.

Now that callers can use these helpers directly, should not both helpers
check tx_len against mpxy_shmem_size before the memcpy()?


Regards,
Amir

> +
> +	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
> +			 channel_id, msg_id, tx_len, 0, 0, 0);
> +	if (rx && !sret.error) {
> +		rx_bytes = sret.value;
> +		if (rx_bytes > max_rx_len) {
> +			put_cpu();
> +			return -ENOSPC;
> +		}
> +
> +		memcpy(rx, mpxy->shmem, rx_bytes);
> +		if (rx_len)
> +			*rx_len = rx_bytes;
> +	}
> +
> +	put_cpu();
> +	return sbi_err_map_linux_errno(sret.error);
> +}
> +EXPORT_SYMBOL_GPL(sbi_mpxy_send_message_with_resp);

