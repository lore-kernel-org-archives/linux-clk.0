Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196791;
	b=ZBcVD9Nc+HtVfEF1uICMQ69ibwuqSLCcb/w84bh3iQcD5CM5F80+NWk/vYT8+Oohu9r2
	 BWeOjp0XXPbuR8d+64JQynYtMVjg7dmGh94z/Mp2J1lNscHBRpyjsMvyW8GI1LKdwLOMe
	 F8lC3741d+T4Fg6ZaVlBK1ZkTWVjq82iZMWopoFMtnvkTrQlnME9D27sj6R4A+SM/XnMV
	 r6Ac3x92quE4dnxlXSznSYJm6zVhhjgzk28cbVCADMdwli4w8JCgXtch4ciCZQVqG94sI
	 roacpOZ+JIFhFdQFkH21ea9J7ooUUpGEHVt2yXE7RR6hNy7uc3FGxrgWqKABrBhdPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
	b=lNHNEBJ1U/8xN+03A7lbVFBBXyEiIBfocCfrvT+ydkJCU4YLMQb35uYnZQ1r1f3c2mkx
	 64fGCRINSCm7bnxS3QFZhpeJ8psWqFduWh2t7A37GuLC0wxY+8hUo5cPcgi+zkhEXqY0l
	 CTzPGkBLRY13B7y2Z568OT0YiY28ysrsNPyINcRt5SA4sgBSlgBwREhSLlVtr9ZQuxOY6
	 +L8yd3mpPt6pPFYOE4Cwy/6X5xkjSXVDcEhDDI86wUb1XCr04Py5a9n0n5CkQ/OJ+rFBv
	 8ywT8a8ZzzE4YUB6TykBCQmyNui3qwPtbxp85HfDNbSWV4T9RpSmp9VpjtRgsRXx2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C194A606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 07:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C194A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhsCxv1+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26peQr4111526
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 07:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=; b=Y1z7F1UotElgwUVN
	CyvUyh2V7woK/4OXLokz5p/utYXY9FoqhZEe5cfBaNRb1HnFkwAGyT1OqZ24GKsp
	EqvU5XNRzExLA+qaH89AL5UROjv/VSDtn+I/nBOpM0GyiZota2TdVs2zm+sVDKE3
	g9yw1zpRZ+X84SOaFvVNKEqLHqJtZw/bXvtAme0sheMTzmB+ugdMkTKANyqRDUh5
	soiDSCqGlkP0xr5Cv95XOqm7RED2VTac45yhDGuTdkewHi9JEqL23S8ipoD8kCnh
	zx0L3IZyvgDsmH80ZTLFAx6jy+Bfm21jkV4jph/LbsIyu1UvSveUZf8QptW2ujwt
	gUEc1Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vk322-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:33:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso96934325ad.3
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 23:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196789; x=1796801589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=JhsCxv1+6+9A8PSXRzx4NfvK6FiHA2XdRYZmw+8HdiTcIoCE/B+eccnZgM8lA6v1JH
         eq1CF4YW5TrwLpTAe9YUjNzQWCgh5DoN1EmvY8+ePYw7189mGjq4IhLKw+H0VIAnG97Z
         geEX5UIt6dUsNIh7Rx0lNzVsXomKZoGjx2TbBlJF7hsQ6V08hTAvzK6VJxIFnjolA4LT
         BU+1WC9HzCDGCxo5k0ij2sEyabXtgi45tsiwZISjMD2MtdFi6Nb9zXEoqFa+P6xodxsC
         uFKSQeqOAEt+l2FhfjogHNY8WRL2PpszODAJqWYv3Pq4ed/z5QHKMWjjrlH2tVOOvlOt
         Xwzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196789; x=1796801589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=09PK4hSSyXqP4V4DsfBKrLXW7M6G7b4g4YnQ8QfetcL6kDwcuqUC6bX/8bq6VnV28D
         cTL4dTr9zcfNuMF++3vsWohebZaUecYpiefVWvcsqlfvd7QDdOEQajcdproT6828YJfo
         sLPFPtPA/Qe61TgjVDw2o5JKO0WicSsbrgtctdZadhFZFH31gUkJKMx48bsk9oxmGRJ2
         dL6h47td8wuiaYX7KdxvAIXFNzGfqINBxtoHFn4CFUgKyq/bpRnAAMhP73htpkw6/XG4
         GpFWxQB+V5/Yw85oFHoxP/S4SG7MVDDXmPoYXXwXYKrHn/+7G2Uee2LwxoVFgGDxLlFb
         kouA==
X-Forwarded-Encrypted: i=1; AL+hErHLxow6aayfFGphvIdcpCHRhtbNmZFppTbaEujDxN61s9VcvfYmmo38QUq8LJEk/PLAaUn1buBsi1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H3rwFC3c3u7ar3HsrfZ9iPU0ZN98FhW/GUgjr2AMBPVrtspqp
	XEAEKXz4DqKRVY90EcjWkkTbx1qtPi4OfI+tQcc+9dgDnp/IBj/i2CHBmShm421KnQZmqaogRzd
	/YSAxKo9lWqKhjD73+ywNQ1vKw0D57SHwv7rGVplLOj9OWbdxk2vykYgBraHAG94=
X-Gm-Gg: AZFdTZeGJL0LUP7TAC8UXpbGFAmuysuX1eqb7GZ/ljfs0TqgacrApFnvpDSH2VNGLTj
	Ii5IiJ3udJHKDtW/YUApT/4FEF8FGdL0hjHv/kaCV9vapejXgHxiXKCPeDWJWp6OltB0upjztz3
	0NkhMGU9bOXGPgfDU/DrblZeoXPaTVoQGetTV5ylHpZ0EnN2yFjBA62etOgLqp/FL4UMAdgKcx/
	F7uA8G+QmrCcu4IFeKHXk3hyScy4bcD46ivZM/3rroWJGsNsZiTLiBv57qPHsfQbNcCbIcoqsca
	tGLLQrN0M/nVbRtWdLeNQi0uMEJAFZk1VQ4CmKn2mhQq+fvcEvf0qgEf0VNVwOw/GN+Of/lTjEl
	chjvyi2LfP0/ZUv6vbb9sNUPlJTqgSN6mgGvJGCW1ZGFiRsFaHZC5HCAV5/TNbpSliHfwWNb3QN
	o=
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433009505ad.7.1796196789407;
        Tue, 01 Dec 2026 23:33:09 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433008965ad.7.1796196788720;
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm195064165ad.17.2026.12.01.23.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Message-ID: <2ee344d6-dd3a-4dbf-b0ed-3120e2b54a33@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:02:58 +0530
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
Subject: Re: [PATCH 4/8] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
 <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfXxMAbXMBgml3K
 TTn7361aINDh/aDnM0sGsOk3wzvyl4VbGkiUMxP9h8/FPSRZX7dfv0Ek1zPsxrywgf9SsJd3QGq
 AHSY16yAFP5pS1W8kivBCbQlKp58MI7oEPfJUAqVg3IxzJwqtbwCzib7Vtz34dcpEroWsw/8h9U
 8G1Iypj/YPEizdsWvAZKCemPgF9cOMlD2RwjrbgOB0gphnWZ+27PIcVBznwsaeYRZm7TGOvBxil
 sUTZWpG+rOXbakkanN0eBNBaiEqlQQDHRXo+K7P5ffq3cOj6k8mPJvqSeB1/qKW0wClpggfIozp
 5a4QbmAc5LIR/sujA7jV5B6rG0bfQUnG8+Ci/KShw+qCidnJ1d1KMjiHNACJ1c4NTocASYiUyQ6
 INLVketCz6LnhWoUW+KMbPsvBsQ9PTZfMQk8VBn5UuAV6ogv/KG+vBNZMItBBxCkl1ozapkxSs3
 zy3XO19TgnL2zk79npg==
X-Proofpoint-ORIG-GUID: H28YfswEU09Te1mrwcrDNLLnNY4BHRx7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5A4meQ0Susgi
 wGni3dMkGe9vT7DVGMp/LZlcF27RajxxpxlHyhJmbMHt8L1+hA9XzXSTcBinACIwR6ql0kdW+nI
 Wu+IO82b6R1Si+jNdxcy4ISPCEutUiI=
X-Proofpoint-GUID: H28YfswEU09Te1mrwcrDNLLnNY4BHRx7
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fc9b6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-shikra.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

