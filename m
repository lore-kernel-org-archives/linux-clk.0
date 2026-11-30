Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026419;
	b=bU4Ijy91MAaQSEZuRUK2iggVHQRSt/S7Zo+JVlCBB2Xhu7i5haKgZ99kPmTdfEcvclHN
	 kv8oFs6RcLLBvrbHuxAWJyZMKa/mHS21jYikEUXqI2CU2QkpLndsEYiS7UVAH638PELwp
	 YlVGgasyJ89Gwzjj4W1E4JrsHda9XMqWqnp8BGPvNV/W1rdK2rBBrPR2Lhbv6crDVkRnB
	 tc7a0YhBK5WJ6LoHscDw/2dWeU6VUMN1e+yyOl+wRWpIbueslxUejBg2qhI/HAfI1BFvs
	 Y+HTclEDg9+GD4TzbFvEDPEYYKhTF7lQfDlCzaMwZBMXxMmiH6VKu0Pdf6wAb6q8gXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
	b=KpNYGPafM3o6eqUJ57QX10Ct3PSq67AefaCHW461jL7Pa6XnrI/9626W2Yg7LMTc5oJi
	 1RMQQM6NmlBN0Klemsk5TpaoeOo6BF0cAT697qQIoOV7BGDQXArsKRGNX4+77kTAsb6hi
	 5YXP02f/LhCGAe+kpyNQvzE2+RBYF0hUkxKHR8g9iNlx7gwyRrEegnt+3zmn7mYUAVWZH
	 836wnwxmurxZvJPSF1EKbNclLK1sIRDH3Uzp6mMaypWewrdAKdNOc97wXYIrUynGfkno9
	 6nAocFHKpegO9db++XG7Opr8zNrj/bY1W/gKScJbGZ47+EN/4de+tZ9N9R2+8NnviJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P9XIbzzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqiwqtER;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ECB606A327
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81ECB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P9XIbzzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqiwqtER
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GJFc1808433
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=; b=P9XIbzzsbzqIje75
	zgmhJ//n7hcpexepYykffE1jGjaLNdtfqU1Oc4hSNd6rgdkZksT/CywauR+xwmuA
	gC33tp53q68Md+jqiKbp0woseZloidkGVPiOMRBGKycDKSSbpRLGqhn4JqGbEgDb
	8RFuqf1wyPuVa3SNdG5OqtRsNy/GsE93C0JbxL+ZhXRY9DUTNARjl9c9qOpYwQyk
	1JeAsPkEpqfotOFmT6tJpjX2Z/cimBrAEs2PIkx++PJlMGInqRtfyp4rckuJyss+
	bYoXuX2SAyZHXGmx+6p26irJ+ln+OWVNwy3pM87tysBbPM3/PwY5dBDEyHlyb3/p
	DB9t3Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5b4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 08:13:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23206081cf.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 00:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026417; x=1796631217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
        b=fqiwqtERQMb8dkD4BJvVQ/ShippHF/4rjs96VKDi1aBH2iAFkcA1IP5plrckX3xsxT
         LXuqF5vPzKJPkAIm7V9VV9Vyj7Cp5lKJtw84gxBRqY1DogMU9mxB3rkjADnSdXULA325
         Vqx3iWZ0kZnjn+wwcpIkO85SyCWvk23Wl2FaG9fcUa86XAqWXxkgfhG+m68C5/JjfdBP
         sIRewGkvnggjYeeRphab4SaX4JUKgskkUie7bv3WNDTXXOeYeIE0oAQ4Uj1GkHL69RXb
         FknmZn78bUMXb29g/ki1XQz/KkBUrFtxzCVXShhbsxRzDxcr648KpDk4dR1LbHDwhoqc
         KkRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026417; x=1796631217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gN2amuhVTbzbCzWqHo9+wsAmLyTgl24wqJZmOEDhnHI=;
        b=hMISxB0vgErTGhFdUIBn5TvhJmbzINcV3mQWr/ikqjo4XlgGwJBUHzqZ9vRKsP0Ph/
         isghS/RTzUG3G5NHlQyy0tiIdzepVq+Drnrr37nNouVTD53TfLkmK9c7xufrsRpFHh2V
         /F6i2O3i02s2nLLfo0i4o7K5+/rzRS9lP1aYhoAeyOYSXdENQunPQ8EQ+GdUV0jHEhiM
         Ff5ETyaLj4BQ6edM3Lf7/cRF6TXA+Hhu0ID7yl0tNgEOnsdFw8WIROwc5afRQoV54cEv
         fYgBbwy0fEHcsTS68jkhjUcBMuP9bQKAD8AJV/8XP37CK6vVfqgjFgG09g2TeXnC679D
         sITA==
X-Forwarded-Encrypted: i=1; AL+hErFx1y8A9cvqopu2EE40RapftKOy06iCCRymIOgIJftmIuYew9EPDvO6TJ5g1wvUY/KfUF7J8k9cd3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z840y9iywZAqZ4uACaQZ7G8egVr5DGftor3geEQ7e6u1z5Hj9Gp
	wuBau8K0ajBjJsA1EV7Azv/NTLx4PxSZ7DWBNStg/2eFFIcIujw8dNIH7GONzEeAPpBfG36un/s
	sLpc2N0V3W1NZshPisWlazxJy4dR+GSaAm4RznCR6fAbigJzsfO4Zz17EQh/g7WY=
X-Gm-Gg: AZFdTZeu9E0WvB33ICpaRZv3hGqbPX8R/DlPkM7u2Y0Vw9In8jQs8/EmD+8Bz0/5eGb
	Fu1/i8kQVCz4yAHuRFxz7vBfQsSokZ1iwGAJfQp4ZCQKo55Pgu1xugRP59XOTdrWG3AWf1o2j7G
	5ILoCrMk/4a8xvVkV1OS4OEDoqmb8Wv//n+sh/sN5jN39PFlUb8C4gXHCiIp6xg4AA3dWNKPL7k
	pT2nC07A7rcY1+cBIECKK4CNCi/FVBPzHytOygl3vx69x+XuLl9+PAzx3Iu8yOk8J0U9jy519si
	JdiMgmJtGNSw8T/AnoKHiRKm/sjnycnG9yBEg33wWIPbdOdUAku7mOGJw8+G7ERugDwDJh/5Zy9
	ElguXWWzaAkx+newR6Rf2HrelrtBYZD8x3ftd0cEfspmq83eZUp81JEbBJj4cUqSv1kZ1Yco=
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr5028752685a.4.1796026416964;
        Mon, 30 Nov 2026 00:13:36 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr5028749685a.4.1796026416496;
        Mon, 30 Nov 2026 00:13:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1134961466b.19.2026.11.30.00.13.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:13:35 -0800 (PST)
Message-ID: <991cf8a5-7340-40fe-9f63-18a18ff98a3c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:13:34 +0100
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
Subject: Re: [PATCH 2/2] clk: qcom: krait-cc: Remove the OF clock provider on
 unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
 <20261130-7242f82796-u09-2@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-7242f82796-u09-2@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX2yHRccFv2MMq
 kZ5Vo+/vLC4HWP72+9MinlRJNsy0RJfh5Zi9H7EWsp7pyNYpIdGyndgmtxJ3DkNiYwljLnH/DL4
 zSB/aDsKl5pjSKgr+Bu3gwjQ0BbpviEgryoPzU2OZly265v5E0BhIH7cnk3z5aDgCXyOxm02+Hp
 qIKoEtPeuk5HQwEQW20CfCA+WodyawtnqjR6xSA7ggtGC9fxjNppJ45q3hbmK2sGSTsO7L1HzIH
 2fWiXw9uHl+QkY2bGlc89zVX2LDiATqeLqb0Mfoa3PZfGY7WXc9esSB/usrcBvjPOqwBKs5kiT+
 FesiOBJ8rLB9jj2mYYETKc+mPE1LtIrHy7033XzjPbk1HrGhk3eZAv4KDTwJosBzoYLqBQOaoGZ
 hdrmBCl9CCX8HLPyVB+DZ2oh9lD+lE8kaanHaptRQ1mlHf1AZdPAv8w0tkK9ZekPuqDAbHrjKof
 1bhSUbLNDkWQ8Iw0+rA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3031 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=QTMbMz9O-ng66QJmYPcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/gpkCDvdz9Ri
 1dG0kSltptDoy4yVXsiMkm5WDnVws+ICi1rL4xts4qGH2nFh3u7YRV1KeRnWERjczSg+f8keJt6
 /toAofbQodUbX+JWr2kzWUfe1CgYpHk=
X-Proofpoint-GUID: mIfb94sQKBSZQ-gfB-TGPqjytjoz0EeS
X-Proofpoint-ORIG-GUID: mIfb94sQKBSZQ-gfB-TGPqjytjoz0EeS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 5:25 PM, Guangshuo Li wrote:
> The Krait clock provider returns clocks from a device-managed array.
> Unbinding the driver releases the array while it is still reachable from
> the OF provider list. Remove the provider before devres releases its
> lookup data.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/krait-cc.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
> index 37fe990ef6b8..cbcff3726bcc 100644
> --- a/drivers/clk/qcom/krait-cc.c
> +++ b/drivers/clk/qcom/krait-cc.c
> @@ -434,8 +434,14 @@ static int krait_cc_probe(struct platform_device *pdev)
>  	return 0;
>  }
>  
> +static void krait_cc_remove(struct platform_device *pdev)
> +{
> +	of_clk_del_provider(pdev->dev.of_node);
> +}

Same as patch 1

Konrad
