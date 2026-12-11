Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993953;
	b=GIQ44rHVRldwRe6itdJeKwe1BTxWTIxXtKpn9wXjJum0qXLjEz0FVXTd/dCO2Lio8NlC
	 RhaadcwC0SYOzJr9PMiEjrNkxpYeUI18FK+MaXOI8b0SOombaz2UViBhlsoCGHEnKmO7u
	 0dfy3EuTbObUXk/hvlpN36hR09NacCAE5AgbBdt6RO6VQR3eYj09q0iscXhWVxyOuRG7M
	 Q3WBcIQDTEbaisNUpdOoVtZxLsa9OMqE/bzcRFeA93n/ejNCh5iVGS2JdOSVfn+Bcp1y/
	 5ASSho1OpRq/35s4fjjtitiqsD6S6Bpt494cVvuJuCfKCQr/yDDS6msJSzfNLkfUspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
	b=w4FGHy2G+U0qmwezaH187M9VsKRuAo5RJDlk0LtZSSG5TGNrlySLq8GbyB0WcWSPUPSr
	 jk2z4XaorgsEoQBJDAMl7z51NXGUy6ULaUtsuL3+ihuzYVQe461gbIFIOkvDVdPYYGm84
	 sUGp2BNh0AmmoH7EK00tpSsYr0rr9KDAsV6j6fa+hjzjwKqIvVHVR5kRV5oIU/FRm1C/B
	 b+6OgfjDHxTMR8+EhVTxejHiZqwDJ5GOwxkRWUeAnZaCIPj2GfwwE9nghDItSQO5dUDxL
	 C10d2CboStYBA3GwCOYsQQlcDCQIgZHgHS/BDjYOYRazXgteCxepDWtllLpjm5X8LnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UdGK3mxD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QfHUKPfm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFAF606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UdGK3mxD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QfHUKPfm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBFs074129
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Bss7ABAhFY5fSHuTfpxm6Bin
	f6RGhB0Qw7uCL/5XU60=; b=UdGK3mxDt3pCGfkoQ7vp/vXc3GvM8aj8IHSzhWY6
	RTHtGTLoQkFUGdV8RmUjAH0bxqIhgUTEIUCbkXsprZ1H2yk3hgTnnjk9dnuEnW9d
	dWreYRGX2/MQg0RCWVz6uva4AUdZwlx1Mti8Fed7u9nogWvoDrF7PSV/r6NqlGhN
	xw2m/kAVRh/Y2G0bTVcX2XH2AMn7u1d4eOOEgcaNSt3QqTOhoBdPmJdDrz6Y0G53
	jIaNrUmV6PGNMtXjei0yGvvfv/7CyizkJZGdRODLIGHmEVDDDzs5KHBQ4D8BBSMk
	xTjCXbUJ5o+YrB90EV9ZDVozusibyvPAptBuof7TPcL6CA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91bub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so16415111cf.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 04:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993951; x=1797598751; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
        b=QfHUKPfmqwu8ERgaas92f0khpfvUP4OnjerYn89HTU+MrxduyCV/8BT7VBPiyjk0Fw
         QhRq9rxZJE4Zs6UEuE3H01wRqKzFcWqHcJLUdDzjQYXWwPFroC9LkO6H6RE5KHIGUoOV
         rMmxDZhtKkbOn+YI6NfNI18P7EwbMf/mcoaNyHgLlSEHvfgfFZ0W6r1d89H4TAyifaY4
         x8OGvs+zU+xuoK+wrYoSrgK/hq1BPFlUl1r0waotqRwp+TqmImlyjA3aixpuJky7KrPX
         kyFku0ijLLet139XhqJyy+Kg/BJ0d7U2NvEl4/PueOR7jZbMXQyko3Qg8Lka7ltn02as
         mdXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993951; x=1797598751;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
        b=J5wm1yc6sUGcV+9/cjoG6WratDWgXQGdYDexSceWGXYzhz1iRxCHV8OpI65wDY16YD
         2Mj/eUJcEGg02Fy3uLWLp9lADcSxbn8FB8KyjyNnWFFcKMGAFguR6BQv9FWR+0dfgO0Y
         2tbb4Z43KQPWwvhQCuhvlXcutCjNyECk0vdpSEV4pc9REwLTAuu1AW7vL5Z4va6+x05K
         WpMqqZbUgfgYdgZWWL2rQtTrcUxKfylOVD97dYgFB83Ihr5+ioeR5raiGr3D/nEBM/6t
         c7W92FScDOd7xQva3UIv4F1G4jnVA5YUBAYihwkUqIpZ1XR6rU99G5Bixkdx9pAX0j4S
         7SkQ==
X-Forwarded-Encrypted: i=1; AL+hErHaGnjYag12MMqPAL2wibvW9IXZSyJF6Ym/8BUYgSjPspVal5x2dO6NUJZjb5uh6dvofyLgqDHyeow=@vger.kernel.org
X-Gm-Message-State: APuU4Z98e+WC3cHShsti2ecM72CLDqDygRa5LFyXCtVmjqP3n+PjNQZ5
	ZldUFVEwWRg6ttRVBUl2Ga2xyInzna+CLyDtaM6efAtzQsEQR0AiXW3TnE9rGL7sxG/ZGY9mATU
	KvBMiayf3bdkYeqEt7rnsRfCbY/hJmY2i/OYX3GBJjGQLjZMd08sfrDvuAbIl/KjIvTexv/k=
X-Gm-Gg: AZFdTZd0A9OhWM8oU5+ogaXSBnKjlu7pG2v/cyxgNX8TS8Y+9aWlHtAVTlEUTtsdvke
	gBxo3tbihzu82KOyyXhNImXVKv2i6fnOrZBatKwM6r6WM2V7zsNP2LW6mO5HQRVahecgwSGOVd7
	PtJmSPCmcixEYoz174Kksi0llbeYQwl3gq4jhNXI7Og/WBBXiFriHhePTA/GqVNnpOckKCBWfQY
	B9wOWU+ZVDYuc1+XV6IKOP2mRPiPIWGy8k21N+RlSIs3+/pFBLyicnAjRtfWHjGCA2murny5nPE
	oJ5YJbAFPfGpRsqe4tTQZGtJF0QoIx95XDzSJM8bMNRpEV7Pch43X/Pst7hVvOG0YMd3EUy5iMP
	Go/x4dK7bCA0YVn8Fw2kOF9XYlJ/U1PoPBv9Q6eWXYbl3oJk2hXEDXswZxcnTwRY2h0OtXsTugw
	==
X-Received: by 2002:a05:622a:44f:b0:53e:35dc:9bcb with SMTP id d75a77b69052e-55e990ed33amr43528151cf.61.1796993950870;
        Fri, 11 Dec 2026 04:59:10 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:53e:35dc:9bcb with SMTP id d75a77b69052e-55e990ed33amr43527741cf.61.1796993950246;
        Fri, 11 Dec 2026 04:59:10 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm42950875e9.0.2026.12.11.04.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:09 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:08 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, ansuelsmth@gmail.com,
        quic_srichara@quicinc.com, abelvesa@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
Message-ID: <lska3jswq5gwdlvuebujwhlbvozms4y4xqtweg5ejwgo4ktcpt@vfcezg6h27h4>
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2V3LjAVTymXf
 lNwsaAzau045NXJDuNqoihUFSdeLr0H3VT2M3nkj/HZw4DyD//d99FEORdLBt6ADeCpa/X805su
 w047LV3bMtxJq0qoor6c6aH2x215j3E=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf39f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Majv_eK08wIjgzjlVJMA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: QOzva2V9IZgJkTh0crxgifS3ay17gXMd
X-Proofpoint-ORIG-GUID: QOzva2V9IZgJkTh0crxgifS3ay17gXMd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX7MQkesIOG2ik
 5dkiyvT7eUeCthrCoFO5KDsJycnQo6JuS3uvPfYFcvBFUOOxY1XjVt0TmXCaZGSgJwJkbMdiFdl
 naCWFfbVTYt3a+T9mU6bB7n51tc4705B4ECGCJalgQ7T6SBJfoCT28GsgcmiiD1QRmXN2DUpaf3
 aYrgjQfSjRDhxhCotb+odo0bc7M6xefuhdTwTwNyyTJHGwo7bxPfwBSFDC6Mxf7ZCKeU4wKB/N0
 BShpgazLztAUV5EX3QhJVgonwEOF11WxyqHcSqYvxc5f0z8sMds7px4h+1S0LMeLPC6pBiD/HiR
 4/AvbgHmRzN9UByy+igGqyj3BakU1LBXOWUYt4Hc6AgjHUbtup4LX2T/RPuiKd9jVdJk7uEDSMM
 CthEBJeftv6PeIOTHfnaJzWx2LWJu+GCPb6MxBgbuarwogkA4ZHxNNiewcSM8Q/Teb3pxAjzKe5
 dEau1miZhp2vkVHWFgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-10 21:08:41, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
