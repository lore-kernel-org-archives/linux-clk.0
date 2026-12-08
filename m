Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739709;
	b=kybJ0sp4WXNzGCFw0tupzgsuaflOY37hHkyXV12DmHs+IoA/X40xxbg3Zb7+HETCy6sl
	 NHJbvoioE9RUQnfHcGCj3yPcdMZEgndDfAHXoPx9eTnHXClcii1YD16/IhDDiQmR0t1sr
	 nBU7UkCaMW1JuPc4mxZ16vpgTx0iNSwM1t6L9GPgz/YTUUF7X0WTcPnc9kzNZKiGbkaUf
	 Zj7OA2LCCNDofXQOGFeZqJ+QwlIPkc8zqihosu0E6lBsLp6nuYnFjyTE/AL8F6P4/HxRP
	 PgOO4Yxckx51r3yyqWK6dWvlBYvJUpTKZyGuSls/vJRUx4+Di9xTIxKIvzBWZrFwo9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
	b=Ay+XT6TlPu3+dO9JFkEX9rLAQVLV6Wu/ZJhBSz4KilKYPkkl6llhc5uM8plGx4aclM3g
	 ULUgOS5/vZAD/eANuttendtYLzkwB5temXbKrQsjuXFYSSdjL6bTGL9ZG80vuzZ0cUZn4
	 oIPoB7Jkra3XSBZpxKctmQ7ApNNDGBn5pEtJ72q4L0iQ6rguqnLFMo51ppXIk1IFD2eBB
	 mdytyvwrvNGJpbGijzIU8NtOWnfbJ6Kc6DOPRJpSx+yuqMpZKHmVLOCLmxi10rWyiYP7K
	 8l91w0a2+SF1/Z/jq7r2vnHLK4xnS9mS6ygq3+sieNHLXnNOWQzDJULcyMOZM6uDf9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270E1606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DApa73649147
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 14:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bhnElJ81xH3FEEqLEdkxIZhW
	KuKOKUKMX8jMiv+wgc0=; b=BYBtcL58xD4c3cw5/Macjd9CFsP+O9Vo81ULQSD9
	Dq9hXPwExWj1gfeyMvIUBBKmahH36eMG/tPjmSSOQsVdij73YzoG9j+WNhT+5iVZ
	8s1/6LQuGBafqZARlTXAlz9xwgydeycd9gk7SQw8rubPivHw0tzVX37lAZfsz8HW
	b5dzbwwAZNIRiF0iIqIawixHfyPO8xIEAl3/yPL4eVVUotf/KySeVXGc0t4Fkz23
	0qsFScxa/hmAtGTskdsH1XUN9UVRP/AmiOTk8iuecPZAbQg+KCVeJ7IMsxRfw27O
	jg8PZy8IWQIdSrDV3bjNTbEed+UMIUO1+la8ToYo209z2w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j0bb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 14:21:47 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso614230a12.3
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 06:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796739706; x=1797344506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=fKtXSnUoWiKfi9vVxeUoZis2YIPnDPtAifIc+1Vg2rFTeqLwqefEDsj6I7FWtUAKl+
         7fhJRzeEaD1pSCxyLnTqQVYIZtl/GVOtIuZE0jF1vm3C06gRWJSRi4B4iNH3vsfwhRum
         QfIgKEViQVYTawphe4AK8bW6oswqketHZcK2/BhAdiTieAPHyR7FIWMUBSj6RXI7/sg9
         R2EfQ+wB0tKV5K1gDYoue3auQRq5TbFOybjVjD5qvOFCStvPynbJ1swQ2mrCIkJQykI7
         YC3TMEv4xmYQSBduC089pM8hJiIARxpRcet/F7qNJrFa3l1XnaupFb+lw9cDxpkz4WjX
         iiNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739706; x=1797344506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=sxbTYNiYoNR8YKPRufh3e9poOO9mTif5+z8MHKCJDt+mm2Jwpgp8CZVRy1DGi3MbPG
         KkVaKzNCL5SAH0zYYdu2MuxBDzI7KA8DQ8OXdJBdpyn83j0GwaojmVHx9yQkFoT814Zf
         BsmV27rGzju9wKcRi5LhRgDx6T4zTybN2jux1pCa2xrwJBNm5pZE4yhPh45ZXSCRRcg7
         yp4HDAHM0kmmefu+YYPTT96j+KtOoHwVOq6nHnMuWWIUJ2WvmoQCUQMZvEqTGO1hR4+n
         WWuAtWkKLPj3BjX3g9k66Dej/G5ecIBfjDOonQJeVmxBQvQ2aqMiTu680vl85DpDW/yR
         OoYw==
X-Forwarded-Encrypted: i=1; AL+hErFdYgpCMb+612e87VTEcCfpUdagpxBfgJ9hiQ0F03cuAmk2iaPd6wRjQqFoGC0+7Qmka+cRwbZ3EB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7sb1JyyKTvFPshOTJtyLEdvk05TGiZkOtU7yH24x+8M5jyKpC
	rgx5QTQ1Vs0WRa67R6thUnw07pDnMGXfXmUUzwcBAfDrMDhk9yICM3mmyqAZpPglTJimTCRVx1u
	zD8eA+DZ79/1B+JsXnpjqKXheYlmpIq3Hf+b0DG5ugKQoEtmRz231Gmhv8AeiqhY=
X-Gm-Gg: AZFdTZddb70ZQz1nh/UCB2w7o6nhc13bEc9iVmq4KScbihZb83ixyjndz8nIkvCSFl0
	uGtBX6855p9/xMjfMr5jD88DdGwnNoY85R6UOCStb29FZLlEfcridzD3LZlDPjmA+XaMV4Hdooy
	hvpIR5iHiGz8QR4mUl9AtT7ZAIaVCyCIlAjWvWxd+cAlgY/Oq+OUHbLzwpBYgYQJwcPesvVIHCl
	3nhfJ576weG35XBudPq+5pQ1hraxPsYjMUaI/TRZd+e1AoN0tyzCvGGZsLxQMgT9pUm8r/39sCv
	kMiqGjRGTMSAWoaR738mrRt5GpYYsvWQW4zYnYQwaxEiAg8wPQykcOE7TEvULyprFAl2gfzRbSb
	18EWoKa3JlnR3/kYUV14ice/XbjzTQfrlr4e1zMaz8L4IDU+YKnrlvL6jTdQy67Qo39siGA2Y9Z
	rrQ9GNlrTM5FS8o38=
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742262637.49.1796739706396;
        Tue, 08 Dec 2026 06:21:46 -0800 (PST)
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742222637.49.1796739705892;
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm7429238a12.5.2026.12.08.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Date: Tue, 8 Dec 2026 22:21:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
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
In-Reply-To: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 9WrojvRtFEw9IEifqCAPlql_eu8OqWmI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX1QXV4CqNnSO7
 6LGcpsXmdXb5c4KXMh3j/quq87PCRupiqk/vbykVKtw1a5Brui+ZyP8QB6Rax7THeh8YZbad3ob
 mG4F7eb9Evtre2FOY6q9DRjzDe/STMd6CpUjqMB7JBRXYqARsaT1vIYTgYQIRoxAxW2c2JgE53J
 Pk6WCyqXFAPceJyeaTUpC6ut2N92csFk804VrerwLgh6ZEXuccYVAp9kIpa/DSrcL1Q4pyHzv85
 yRLAQWzk3I9mcpQDEbWUpL7MN30PBwgdfAdZoQMxvzT6iQC5+w+KtD7gCe9nzq8KGjlC5mowfpP
 emwCi+SFw9qKxB9J//LJlMVdAS2rltvly9sLstM3ktXXz3+V2wQTFvg0VdQJqAyVGwuALWPLDYK
 5frrLFfKX/wRVCAdt9oWQxR6Z4UWTlQsstY2werRspufIZisP5dJwOGZuWmI9vju0zQKEAgV8up
 /gptR0hXTgCNm085MGg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18127b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gSzoxJbKySaM8ekYqmAA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 9WrojvRtFEw9IEifqCAPlql_eu8OqWmI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX0wilc9Q1Iv6l
 4R3FhhmlmTCaAtFwLQRDQLh9EaAA+AcRqApoONdtRxGXp2qodnxY3N78y3LZKeUaq/vIeAFGhIA
 s3PoSxs0jl6mKjvfnZqF/3OPEoLPb9E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080050

On Fri, Nov 20, 2026 at 04:14:19PM +0530, Taniya Das wrote:
> The Nord SE GCC provides clocks and reset controls for its I2C slave and
> TSC subsystem. The clock IDs for those resources are not currently
> exported, preventing device-tree consumers from referencing them.
> 
> Add the binding IDs, then describe the I2C slave and TSC clocks, resets,
> and TSC parent PLL in the Nord SE GCC driver.
> 
> Changes in v3:
> - Collect review tags; no functional changes. Picked up the Reviewed-by
>   from Abel Vesa and Jagadeesh Kona on the driver patch, and the Acked-by
>   from Krzysztof Kozlowski on the dt-bindings patch.
> - Link to v2: https://lore.kernel.org/r/20261119-gcc_i2c_tsc_support-v2-0-dcb91a0b0013@oss.qualcomm.com
> 
> Changes in v2:
> - Drop the se_gcc_cnoc_i2c_slave_clk_src and se_gcc_i2c_slave_xo_clk_src
>   RCGs; the se_gcc_i2c_slave_ahb_clk and se_gcc_i2c_slave_xo_clk branches
>   are now leaf clocks with no RCG parent.
> - Drop the corresponding SE_GCC_CNOC_I2C_SLAVE_CLK_SRC and
>   SE_GCC_I2C_SLAVE_XO_CLK_SRC binding IDs and renumber the remaining IDs.
> - Link to v1: https://lore.kernel.org/r/20261107-gcc_i2c_tsc_support-v1-0-433d02972d7e@oss.qualcomm.com
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
> Taniya Das (2):
>       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
>       clk: qcom: segcc-nord: Add I2C and TSC clock support

This change landed on linux-next as commit 2c2061b3ca5e, and seems cause
a boot regression on Nord with QLI boot stack.

[    2.312778] Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
[    2.320560] Modules linked in:
[    2.323729] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G   M                7.4.0-rc6-next-20261207 #481 PREEMPT(full)
[    2.335066] Tainted: [M]=MACHINE_CHECK
[    2.338929] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (DT)
[    2.345817] pstate: 214000c5 (nzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[    2.352971] pc : regmap_mmio_read32le+0xc/0x24
[    2.357560] lr : regmap_mmio_read+0x44/0x70
[    2.361872] sp : ffff8000800ab9a0
[    2.365294] x29: ffff8000800ab9a0 x28: 0000000000000000 x27: ffff000886678fa0
[    2.372631] x26: 0000000000000000 x25: 0000000000000004 x24: ffff000886072a00
[    2.379964] x23: ffffacd026fe0058 x22: ffff000886e99800 x21: ffffacd027ff759c
[    2.387299] x20: 000000000002a014 x19: ffff000881d6d8c0 x18: 0000000000000000
[    2.394633] x17: ffffacd0281cb798 x16: ffffacd0281cb808 x15: 0000000000000001
[    2.401968] x14: 0000000000000006 x13: 0000000000000002 x12: 0000000000000000
[    2.409302] x11: ffff53bf861c2000 x10: 0000000000000228 x9 : 000000000000003b
[    2.416636] x8 : 0101010101010101 x7 : 7f7f7f7f7f7f7f7f x6 : 0000000000000011
[    2.423969] x5 : ffffacd0267b2ca8 x4 : 000000000002a014 x3 : 000000000002a014
[    2.431304] x2 : ffffacd0267b33bc x1 : 000000000002a014 x0 : ffff800081c2a014
[    2.438640] Call trace:
[    2.441165]  regmap_mmio_read32le+0xc/0x24 (P)
[    2.445745]  _regmap_bus_reg_read+0x70/0xb0
[    2.450056]  _regmap_read+0x60/0xd8
[    2.453659]  regmap_read+0x4c/0x78
[    2.457170]  clk_rcg2_shared_disable+0x2c/0x84
[    2.461755]  clk_rcg2_shared_init+0x10/0x20
[    2.466068]  __clk_register+0x1c0/0x970
[    2.470033]  devm_clk_hw_register+0x5c/0xd4
[    2.474344]  devm_clk_register_regmap+0x44/0x84
[    2.479015]  qcom_cc_really_probe+0x448/0x628
[    2.483502]  qcom_cc_probe+0x5c/0x80
[    2.487187]  se_gcc_nord_probe+0x18/0x24
[    2.491229]  platform_probe+0x5c/0x9c
[    2.495009]  really_probe+0xbc/0x29c
[    2.498694]  __driver_probe_device+0x16c/0x19c
[    2.503272]  driver_probe_device+0x3c/0x114
[    2.507586]  __driver_attach+0x94/0x19c
[    2.511534]  bus_for_each_dev+0x7c/0xdc
[    2.515481]  driver_attach+0x24/0x30
[    2.519164]  bus_add_driver+0x168/0x204
[    2.523112]  driver_register+0x5c/0x124
[    2.527060]  __platform_driver_register+0x28/0x34
[    2.531903]  se_gcc_nord_driver_init+0x24/0x30
[    2.536488]  do_one_initcall+0x58/0x180
[    2.540438]  kernel_init_freeable+0x218/0x300
[    2.544927]  kernel_init+0x2c/0x1e8
[    2.548537]  ret_from_fork+0x10/0x20
[    2.552221] Code: d65f03c0 f9400000 8b214000 d503201f (b9400000)
[    2.558495] ---[ end trace 0000000000000000 ]---

Shawn
