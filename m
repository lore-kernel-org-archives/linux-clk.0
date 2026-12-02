Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196640;
	b=rpuzr1covwBa5Clu2j9GWhj+RlzGdk0xXZHtrnSjg+XPu219qnpcMH8VTBhJvGFru2W3
	 F8KWffAzcyuY7wvzE7TTEXplp3J8TC4xFfXLlbYyfP19sPOGkUz/DrP6/2rCYIeBluSNC
	 0vBHHIPTOc9l42FwN8djIBvDsrZeXx11ER+fibj8/FX1ZimhctO4D20mXoXvDSAU72KjG
	 DrvkGCGA5bIM/kneZECUN8SktxTCNGBxK0phNWbCD4OV5msP1dDkJDEZK6iydd7Xh8bjy
	 nZrti0M88ryAy2voaCRr2SX0uUc0Q7q8ShgA8VoCuMLiSOgdk1rSSdowvSjdX1SEhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
	b=hCgN82tnrZJaZSogGkQqb9lsO2P1asDDZbuUnv1EYgPGD4ZEB0MpNNsvWqBE0Z+2kIQc
	 f8U6XbfTiUliDOmeFLR2iMTQjpZIANf+IsIpU6XSpAjmU8WoT8Ze0ucfJk7EUKtVee2OY
	 GcAcTZzzDqMzatDIf8ZwGo+/9eP2Vbgjd1CD3Pg/mJXeI5i7UlRo/unbxIlx/HmQJJDtY
	 lShRZCLZP23N32eTc1B+a0UdR3kQoc7+0Eey4lU3WMOnP0tEbDhhf1FKxDMDN/4hvNRC4
	 IUafbmIM/PX2FWcLdHM2kBWVN612j2XYQJ5gPc860cdyviIgZaggqr7IylwsJ4Om28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DH7SqDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADB6606A329
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADB6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH7SqDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPwL4kLH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGYm3829938
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 07:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=; b=DH7SqDT/6dC2mG6V
	gK8l5HsX31xk8vSvRKRpRqUWVHcKqzYbGpt/fM3mrfsWIv3OIDvb+GCzOkacrJ7E
	fq7K6W2/dvws/vJDIH2szPBpPOgw9Od2iGKi+M+NcWarlntlKJ/76rvTMlKZPy3z
	T25mzA9cS1dyw5qNB2IsonfCwGfREXCyHshLzSl3CFmf6XlmGd6WR9qmBqAjkT+d
	HKjm/9RUaYRmHsk50NLcMU12v/nIFjTBCwYZrVFa8b9U1BA5nsz8hsZlAMVkY5cq
	r83d6ZfzRgXWDAG8ts2xSopTTGSFJI8g44C3sBgR7vBeDO5m26qNBQkTuJsOrVlp
	LjSt3Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9j9t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:30:38 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b7614e9762so9110831b3a.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 23:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196637; x=1796801437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=fPwL4kLHNmakNI6Fc7/Y3jrtn0aIDCRJExZQKbrQUMPOAuB6DWLLM42HdRCtV0TiEY
         uHz5pReTmaZNg2yqYc4hThXTRTlwMfZMPS8y1cg30xcCTsNRyzCnsITlXhw9qdfuVyqr
         YeflgKDsOEwuuz+uZP96s+7mvcva4nF46abV0ViwPUdosYBgK4GUbyBk33womlhLRfVW
         zJAbUF6zwWaMKyZFTMvlXXpfLfeUTke0sOiP1Vd6Y8qYXayt5YC8TNBkL37MIIZ7eQHd
         4ZrZD69CizC8K4V/ay9p5bQi5bkuQoKBitv4rQ8GS8dpfpZZezVzAQfLmCdADQoof906
         ZJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196637; x=1796801437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=RfD/k8Tss8xWtB2ICL7DeQozRK3EHoVfXGwREBhQzzg4+bXWbP3ZFBo56eTUw8YqjH
         M40kFGHYxDa8iw4PUAMabuIuRjn4wnzP8VUAD3NJBfXIVtHok4hXvpYZ8vM0DP5f/ET0
         pYVF98r/SJn/ad6A1KwxTcv+oq0fbZdwAh6QcoCGBam+g5iA2QQ/nxpBvp/BJMO8ScrB
         HxYBKJZqxi9O8mSSLYIWnngCuACoQ+RgizC4MX2NPZwSQvi58JvSK1ZJG8EURcbdhXo4
         dnygyY+C3XTpQ7AyyiqrzFczu7P/+EGG6DYeWSLBMRHkQuRqZR9zh+Ed5ZLNy20gGELG
         lk4g==
X-Forwarded-Encrypted: i=1; AL+hErGJPfSnQ+D4nI9PRxnHVNfT76CpVtz+y4FTZPXDUY/hcu4SKwCQ+Eev3/Oj7LBSijJmuKeRqiLDJTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z92r27maY+bsZS3uC3DtSUYBeQDDUEH1Z/dJYw459m2/b+35CGM
	mjAi/HMRuq5ARFhObeBkix/WJ8ISthrzAj7yPt1m7Y4o+AEKitMLlgm3inbui5LNSzqaOrCuY8s
	MTB3998ACjxxyp464GJevDVtM6lDWX60NcUkItmfpqUt/jSamirIpeGsrSPB+rq0=
X-Gm-Gg: AZFdTZdynddGR4rnA3aNQ+wucariIYdsQTLwVm3rjcH6pYTSeG07okAl9B3xdYo8rAY
	9Be8/aY/I5AUorX+LeHHeM41/Yoxw+Bn3FdboQIQuXnc5mUYiigNwkITyur1eThZLHmaRNRxn/J
	sU8NvFJqIOAdrIQnevPRHGVwgWTtLmF5yjYInm1zEVlzIsF6FpI47nrymnt6RI8rLGFNmAyTSkB
	WLojDqjmzcWXxEEfHwEOXfS5ixGs6Pxst/rkAHeik58BO6A34Av1ipZYNiMFF5cN9CgDNdBUtq5
	zNl2/qzxF01ZncBEvjJ8KB8OxY7pBQJEAoP5uPSpy67p1wkorLDp4a0f9VGjwz0KaIsgDaJoes5
	ygOOgOVF0M0hh8hEdOEfkrztoxk/BlnwQpmr7mVXwbe6wIGQ8Y3QmbsviUNYtBzCliJmsNNrgew
	==
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037042b3a.56.1796196637221;
        Tue, 01 Dec 2026 23:30:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037020b3a.56.1796196636791;
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17740206b3a.16.2026.12.01.23.30.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Message-ID: <cb1aef10-41fc-4d5c-96b8-6c4738bce194@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:00:27 +0530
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
Subject: Re: [PATCH 1/8] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AucAlZVETAAcpTCMGXHuMpnFrZZ9RddY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX0w95FNk6uj3h
 uXBvzozmW7Zw0swlrgUDqGG7lGOMUDH+DUG8sFm/xvxiJOIeFhw7WEar5QLV8fhTtA0PAm4yqGo
 qzXRr7vJCGqWreKwTt+r6qSDxpPZ7DU=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fc91e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: AucAlZVETAAcpTCMGXHuMpnFrZZ9RddY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX+9CcBj7/uMMN
 xUUI7V8uiFUvlLxaJ13kJ4t+LdOlCXj/A7h4INupQN/vY4aS3BlrhmpFSSwCPls+b9Fvpj8nUZN
 p78f+kXqe1bmj7s6oYodBIHwmJyH/Mf9QK8UYgnSRGWF14cvgj6meon3/jWUOFU467V1OFOuzPD
 /jSXeQU/TuvE19PktHvN2ygavVy36PgwuPa4dHY2zCuthxQSEhVMDehjc8XVx9U5M2O5CjtcGzs
 lP04f8CYqkbwGnN47QxkMXkwqS21JQM+CQVn/SdKEsQVg4PqJYludXovnCkOmio9iGMyUlxULFS
 M56ZTIxW96974v2L60AuGeYjtA3ATWyA7UrgM+3IaYWVg0jQZHqUxp007ycqs9yV58HXXKubKzX
 3sW2ERz+UciZUaKlWoWwsynDhZTo+I8Z5prNADM/KMnU3yotDXE3V4F0iOQJhtkY+NmGgQm8NAK
 DELdfLA688MvG3+56jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
>  drivers/clk/qcom/gdsc.h |  2 ++
>  2 files changed, 23 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

