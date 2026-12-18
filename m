Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590468;
	b=Lgr1PDIle8faUGh35qsqsHJ6YauJd37BTMCTSbOAjqtCimt3xHSbyct4nmYhVDTrE+Gv
	 OdsiJjks6uQRzH4LG8Un26Vh4ryPvMm2a6WH4l/HdbBdeOtKU76t1lR3J012BNOK54b40
	 HD5MteevG4+CBpu4LvmYxS7xjE/nfUv7QVTrRwcLJiupm+x6cCHCdBEXSBv5/Q8klmb1j
	 osgNWEYfy7XChyTcAKMmWLAvnJFufuzQQkks3n5oYVxaXOBblBQcEs4UwhB0Dis7iOqCt
	 uO/QO9ru6XoTki+6a0PPz2xHxzWIBSXaEtowkNI6mgYUzVMD4PUocgPU9Amqu6AYuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
	b=Yxj01gvZ4VC4eoVB6FdNBxAqP9IT3jccjcqc1daJrLCKyUjVne/K+yG7k32nNlee7ApN
	 gWSEpdfyaOqAjmif0hJtmvs4sK/oVJuyVPrsgSOdofb/ggyMlJt8X1/AM1QiEgsT/DE5T
	 3vN/EQCE++cjpm7kbQ+UDQQxYAxTyDvYhE32W0u0O4h6Qx4/Bzjd8KjQceaRbM2Z9uE+2
	 K2uA3NZV39oDEZJ/J6Yu5U7/A8wPwAWq3kcISK79qidcn0XJCV1pa7uWx6fTsHcCUpmmr
	 h9ogB+IwJCozzQYTB7ojovdkYtI/H49OC5ZZDVXFLb1AD21DO1ka7H9CS+C3ffeffhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556C6606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556C6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsMg3125017
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=; b=FheC+9GlkQKivtLi
	Zc8V3LXlKFVQfRMefxcXedV5kVH/GmWhORfnaRvrTvudU7++/vXLdI+EZjXZbWSM
	wxLCG5vGPsxF/HrI6EvEQwaAk4DqHD63ekYeCF9Ue382EmPcFPCm5DWW6iafX2HQ
	WOoTFOuFMOVxYeXeXvpZ7L8lrV4f68wwr/TT5Y3LfCcnDg/m5DnIJvznn2xyBX6U
	zmSmT7zVJ28Eh2ao5pFnrRHXxIku4P9RxZXZwmBPgf00TOJkhRZyMJ05VqYcBB4t
	F0+A962rjvpb32STWnbTr9xZUhCtLm5ki4AjGBArBcdbv+fg33l/CVxiamT7LIOC
	UWN4hw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea90pn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94fb7740639so22922085a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590465; x=1798195265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=irO2nMR9CY5GIEbeqVJz9SYWRjpCbkJRV9PFBTejkLByy/9yr2nlwyaZH15w+ZVcZ2
         usE6V8of4tQtXrkOzxFsQ8H0AKpZq34uuVbSTuQIZ/SirtgybIoylNTgpuyFfFlWBHfa
         Wk7b61xPKxCq9q6yLYgtnm0a/mXGyXnq1Ka1rDDZdXCjTv2shyUblVGme4jfdMXuD/iB
         btpT9soqNJDE+2LUFlAJ5e2qaYSRwuvkym7Bqx9W3B0aR312I/tjA0XGjYOuw9qbV7Sw
         H40XzhAeoCMT6JufwF2B7wzJXloh7pBw9/dawP+9wd9CXtHx8fpD1sVSQs56QiXqomEk
         cvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590465; x=1798195265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=YJ/f8ttNjqIMSGor7974n6rYsclr53egC5JayJz/zQep/5aYpi6/QPR2IKnOyquEMv
         CAKXsJeRQfWPqPVOtfvOoQ0qLFM7IwJOr/gt0lMEaItusPR/8IU9GpycQ8J/f8nHP/Of
         WpBgY8n+SKIet8DfYIpbkxOz+P2CknjnEY82vPU77zkDUJGPzs5mdZbCdPIPkvgqRS43
         7+1rlvE5hagyc0Z90TJXr/0NZaDQVPAVhRrHvL/eI1bPMKFUb9lNv4yqLvNc/j3B7YfJ
         5dbBxoFYevwmp08R07t85rGkPKdt9EZLKCr+1bBBfUAHp0IdWmZ45xy7FyWtJrw6gm2n
         SlEg==
X-Forwarded-Encrypted: i=1; AL+hErGzMI1qLrY76zliSlW1kXYjiXFSUkTiKk7YIQu3RaxG+2dNn75TWSoyXM/h5yLq0324vsvZ4efat0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnyS0xQx79zd35joZNGzUtlS+G7d9ZDwoD1rgOzu8ZBAl+tqHH
	ccqMiF1vjx1/0uDr5xfGoDs5Mb1Od+EHEj8sH5LC3fSWLbeigM0SRfCigM5ypkjmogE4t5x8Pi6
	049AFgjVRU5s1DZF9zPJdVLXlOPBafUDUhyOlrYVT9t6nMw8VJRHL9BOZmdKTL+0=
X-Gm-Gg: AZFdTZfy0sd2/0nB2r2EixasZonElOUcCX2N2F2nQPnCVU4iRTyO0GC8ZmbeRRxIfnz
	Av/jChgO9zwIReNjgsBqV55venUjx2gm6MVm5EWAD0PpA/6wk238WCbSzEGP7o9D7hZKsSQglIg
	VodEx3qGned3MP4oR08QkdXNO4uhTpLCT0mMNcPduTyjLhnjXKq9fnauP9umBnotUuQE9H6L68n
	mzOSLi4ZEwkiB9UAg+mGIqRRXOmnIVxkF8TMQ9acpYKL/oDz4gs2VdbBbiR5VD/i3ZLRgrxEbjQ
	TNpyC500IGxPpnUvJQPxAZDZ58Afut86LIOeS4s0Xiy5Bf2VZH20bvpPVCtH2jiIjfr8ETJstOF
	KTvTkNLDyQdaCD0x1sfWkfJNTs5JxvfPlWLVIYUM6jNEEwtkfDYJxpD9w/b+Oj9DPnsIwMaNlQi
	5fz5U0tA==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811889285a.6.1797590465455;
        Fri, 18 Dec 2026 02:41:05 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811886185a.6.1797590464892;
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3905198a12.21.2026.12.18.02.41.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Message-ID: <492e403f-8cd6-4a48-aa97-4d8a7a014e0d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:41:02 +0100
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
Subject: Re: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX2JNRby5LBDsa
 Sns+45UgTaA1H66uSrSMVD3PO8k5qQYLYNYd8/Bn4lRt/rDxaPBdaTX5flBtNUa2K1kxpMU+qJ5
 xlKvVCijuAUt6IDmP0uNLIiFnp7fSf6YTgIIZfU1WV37OGqYxHFKmkiHKKEKgEHGhSztfsHoYDO
 xWgNejhdZ+UwAH+ZMnV9hc5JoxvVEA5aKECXAaOQ1kyiXOvEEZdVr9YqcCeZe6hpgEcvuh/AIF4
 FNzip5nEgchAkXIT1f/sHxK32uLlXmFqNhi4N1s84Bn0Mfu/gCdoMCG9JVdFzC2r7A5GCf5LD4S
 IrXyfXrg0Yqx9+2669VO3DVNS9gllASVQR7ZLiKsCD+ABeEuK3ccp960SyapDZytv9uauu/GPzL
 DSw3d9JVi2K/EC/UxR5JpPLEXdthTZADH6+D9OAjXoVXOmEgAgiKRjVpKS2sla0mvWN0Q1yykOD
 n989WaOfwlsFvA97rMw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250dc2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=eTmPQc-1Utp_Pc0Npa0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: kRNiokt-wdnaf1GkgctlwCnPeM6ZXtsS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXxfeQUpALSx+j
 4Kg4snPoFvbcG1FnvqvLL87diCJN1IHF16qkQx8QOYowPOHwabOkBYpFtkJKrSe6/328hXKJ4JK
 lEMz5re8y4gYnBRNPXgsy9XsNjK9AX8=
X-Proofpoint-GUID: kRNiokt-wdnaf1GkgctlwCnPeM6ZXtsS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> If gdsc_register() fails, the power domains it has already initialized stay
> registered with genpd, while devres frees the regmap they use.
> gdsc_unregister() does not help, as it only runs after gdsc_register() has
> succeeded.
> 
> Use devm_pm_genpd_init() to remove the domains both on probe failure and on
> unbind. gdsc_unregister() still runs before that, so it only has to remove
> the provider and the subdomain links.
> 
> Also remove the links when adding the provider fails, as genpd does not
> remove a domain that still has subdomains.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This reads "I didn't think of touching this area until Konrad poked
me and said it would be a good idea" whereas what happened was

"Jesse thought fixing this would be a good idea, and Konrad
suggested a different approach", which is normal during the review
process and doesn't fit this tag

> Assisted-by: Claude:claude-opus-5-5

And this, again is deprecated 

For the code:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
