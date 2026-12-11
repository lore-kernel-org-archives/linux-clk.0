Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994055;
	b=Ci118ZNnbFCqU0ay0pueVH9bL8fPbDPhLed7HqauNa3VXF6s56Vve/qUewvJDrXntNn6
	 Q8aNPxJbBXOoCvo261+BKGYXcnJwJpOrPEy9P1rcxk1pAoXdGG1okzMTW8UoiIlTBstCq
	 /PldnxExo1CNqNrohKh52vw09lwZGSTdQ+S0z/mAusa1iEK2AKuo5fX+iz6mrayjyGBhE
	 hoePV+aF1+vn6L7x/Bz9fJIkAL3tPLnCdacVwNKrT8+1t7Xu87nKDBqZU9xT31yyhIzLm
	 ooQsuaxdVk52kUfi2VpvQKSRb3Io9Xuwc+zjCX4aevxIU7Xk9MLur9cYSPQq08whLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
	b=Ay9dKeJ9i3e37cRRiVsl98otPG6YhpojKOuk0x0iTqDrMFl37CAtFB570wO4Vp0SUUOC
	 VwNuAeyaMxunVLgwDXKDoV0EEEMt7Fv0sGfwu44Ay949SqiVeEH8sLfPCT/wMxEdv1MAB
	 4+iL2N3o7rMTV61kTjtZ5s0+4RYwTGtG8IyepViTnEbHX7PgxSOqXgCcsCgLrcZqKs8Sr
	 Q/xGHvMaISxb+FfUi/MbG168gt168Mk9fwN+iOoNqkMTXTPE1vWuE2RejXc3GdSZLjulc
	 aZuu0MTsh6yoES77I0IMv8fCg9PDJGN0MtdiJFwZEZBL8zWYO0K/Ig9I3Q9y22F5gVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC6F606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC6F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFev3882434
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7GIy998lxn1YwEZjlOV2KG1i
	U/g6cgfbZdwJso6sJZ0=; b=Vx0ouXpNa01l4Pi01+P/LiqgE3JHKrZC0Dcf3XC7
	zAs6X1cwgHZu+7PGJo2IqspikpXQtaAwC9ZYJWAA4VZlEhIhk0DvOgp5rONT0MPO
	wq0h8vI+7VvUbwlZdB/bvQt2ga+fKfEqjUbcE9oxUxS3zzp38FbyeJBV/i/26IKo
	cluU3RmebG8YXIdMXjbfuMUSCLxhf7LtBBX9HOgO7YdiVSzt3tlE4lrWtTq/4tDG
	yMC+jGN/eqa6sMNcgq1nbAOglV77oOd+/1P+4h0FnN7noY7Mgf6Hynm/ROZs+Z1a
	vY5M+M+xHCccckPogR9ssTzabdVRiez7nSrw15jpLH9MPg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1cav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd762487so25611246d6.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994053; x=1797598853; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=S43mX5I6YJcccfdebOVWJkYlGUggLIt0IiBrbTvkumpP4bjVFzAtKC2xO6VXEz0sdN
         re+K+NG8qHO2PD4S+ipDw9AhUx9ft2T6XxDGksWInaH6CwICxOL/G/cUvTt3dwNd79bQ
         qOzEKOtBXby1wJ5iYW1Z8cOXy+qTG6E5+IaQ8TTJy0wXGrPydlOanmd8VM/ejJh8uZ2m
         jhD+d+pSZ57dEWxa90K7eFs/6iFQTsJ2zIQtR7ZtzmYcdbu89T/8Hh4lBzl8MhF17eQv
         5FUl79/bV33+yvbzdqkt3oPsauwlBZ+tCHA57AepFUJWEBYPN1l1wOWsCQ1BRTy2J32s
         9fqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994053; x=1797598853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=cULhIeVNi3UlKbulkpG3d5jDp1h2dn+VWANLIDimHz1kmUC8HJ4+xHBqvd0yH5Pd4J
         seP46mJ7Sg5iqgzVAcKgnmyMl/8SqMhvluGdLMbOvalv/1McrZMwTMYcHZVjkGE7YJWH
         ynZDqhPB1UB2RHfdTs24oASi9kCkMQYjvVdFjAGb2l3goHHWHzB6L9fvPuNcsnlAUWH5
         DyQDs/6kQLfTeZmmDY3MdbD2ojvKxix7MQarD5AhtUgz7FRlAFrtxFbtDE/hntC0dG/Q
         v3M2Qk+2y6b/DwOe0Lu4vjm/jFeDLPnRQF6cp555X8vD0PdxLL4h1a95cQJN/JCmWapI
         v1bg==
X-Forwarded-Encrypted: i=1; AL+hErEM0hFYN+71TxnayIwuRrZQ+blr+9cdbF9R1vIJAoSYi4ipk+E2Q/Ad0y4V5gmls0IgdGT+ovZJL0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jp3+WyJFcpnQ1RozYQwWQvoJu8EIhHIWTSnDPL1kGMSObbDBL
	+ZRCCsZCIX+XP6mJNAYIgDR0PN/RinPMPAT20AQ5OO5lOkxWte/8CCNsPqWBZZBz+cp0WT7joMO
	L0vqD56bkoryDPBmOppbZkjHliieJiHvDY6u24Sobp2Uhcn/xHjaydYrOvE66zIQ=
X-Gm-Gg: AZFdTZePzwFwaSwPVWcme/NQGzrS60+Xv0VcWsy9Cn2EdSrOq9OMJDGjlpZh5TlTpmw
	EUGM0m951MGk1VY2Awozjr+oUjz6bXS8NU2EPtnT8vdjn+vb17vmL82a9IfECzTGC8zujnSRw0I
	EmX1mzO6WdHH43RX6TcO5mf3gCz3eta0fW7MWR+nUfBODJdmQq4UsbOKo9Pi391K8dBiWy137ip
	+5vb/7w3Y0jMvltaWMCWbj7gydBzVqiDOZC9pUcyjVGS3dCfdJ/msq1eS4xdtllO5FKNTG847QR
	2u0L1o2vkKphB29lm2NRLioT7+xP1qZ8Dgr6+wsu6BCFnZ3lotdftutL8Ii6KIP/zmgeDwY7zuX
	66PMy+Gl7Yi9LAitIPI5ZoLcnRAa+uiBLdilkjfwnn5EEmJ/Hgk4iFpRNGpf2B2QO1MUFQVWSng
	==
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50167681cf.15.1796994053063;
        Fri, 11 Dec 2026 05:00:53 -0800 (PST)
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50166161cf.15.1796994051929;
        Fri, 11 Dec 2026 05:00:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm51702805e9.15.2026.12.11.05.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:50 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <6ruqossyt2klynswkai7k6abfx32pwnw35sxud455ltmtpar3l@abr3vzrycpxt>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: pj1vYsZzt_YYO3vhaGmTdA0RR0tQwFKU
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf406 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5LYnByWVW3wa
 MsWoSIwary6UK+AxROG1yJOf5oxvd0AFpwlvYxOHrrZOOFW+S1zriLT3cQJidxQrd2Kca56rtJM
 oh0OyIFhXv9WVl9UWn47h4al8dV8O+ShPWTZtfm77+f69CikO3SJOi9xUZCQXqjFHpuaOUGAn96
 4GF4BFf/4/Ntgnil5iCsMoKxVvLuzdH5joBojW03af3kIh2VD++00mXO0feF7fUcxh0myqmx9fL
 fHmtZMjaLHthSGSLF46LeMtLUYCmR1yhjlRSsf6ip79aPB8BMWcAsGE1KvZsRK26i88FzCUadr4
 P7oj7oPGUnLXvwQaX4LD7p7YfdH5h0lNq8R1PiXmyQWw2yvk8QArnlQRhkCcKaBr/5anCwA52X6
 nHWXHXw1ip67ll783ukMllsNxvPdBM3Xz+2+2rmK61esnJhFa1uKIrdh4IFrMjZyVA/ucFAwhWB
 /Zfzw3VLcMTS6l6tbkg==
X-Proofpoint-ORIG-GUID: pj1vYsZzt_YYO3vhaGmTdA0RR0tQwFKU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX0ZWWJxWkjV+c
 edsi7DgZLUeUoSckarwyag2DBnIDi8vBuqU1pRIYK9lM1EzTtTvnY8tyBYrX0m5INhJClqFz4wM
 LC0RwxcrqYtFr6dK3jqxzUGnLwPBQa0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

On 26-12-08 09:15:55, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
