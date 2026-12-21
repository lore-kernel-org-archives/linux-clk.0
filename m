Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=H07ks4mR1v/Uvqr1aRGuJOmuo1/K+ouesqfvXgjfvSGX54olHVpB+74Tp67Ayoj8l1Tu
	 jgHfewPJE1JAXxPECninaHBfAzeGjAT5g+qmSoyIBv2GbCCDuAXLDcuTcKDCWguQFubTW
	 lkw6eFO09EfF52sdFq3FCE3BEhxfQhGqGHoZLm6lWghF4rs8fr+2iCUvKhWoNSzKMsKgs
	 qgKFXsP/Zntx2lfg0HaEgzqFxZtqseYnCnJwMxEuv5q4QsRFVo4EzwVJ0ohwb6+sX261A
	 Cihm2fsD9TebdZ5OWFHpq2x/wUpHKlx7gk3EzSAtmldREABcocry1x59pnEgo5+JO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=FJ5VoQRYoi5dKw2MMbKQhSAU32NFOgx6PQ1jerOrCvhyhpcq5ILHQdwKu25qDNEY3Ffc
	 XrMppOqYx/uepPgaXtY8oACg8xU6UD473gZK0PkF9aNN2+2whhL4y1MjZqtu71YEBlWbs
	 Pto/yIdtJj4llGwT/ipKg+2ufTnJgp9nQzjGbuFCIgLxGz8N3Hj7Hpd9KgO2rQTzli0DA
	 eq9Xf875XYtlolScJROR9ysNmHd33yVfD8b9r89rIFpCOjc8yK+R/KdCflgFC7qKU/do+
	 fnemCNA1EBTOdBZqXonjgiWtDCVvYkkfDpRPDTDPGJdqh5JEdLiS2WKChv7Yk+f7ewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S60V/ey7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8031606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8031606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S60V/ey7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agHe2525054
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvx8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f238eedbceso2313254b3a.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833032; x=1798437832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=S60V/ey7NoaPe7lrFzIQe5rgN6E+izzg+Q9JRgR+DGoLYzrpsn72FscGmzMj617fGI
         mDVysY/hRN8C+8s6V3jLFVmcQdeI3VSsYQd2tp/aqk/y/q19asC4iHAM34sYEvRmD5pp
         MKjOdF9rnt2uCLsmwPW3gQDZ2Z7u2QIfyTO8eZxlOqGrOalDfq938Nrxh8LuEA9gMde7
         NrdHaBNBHwsTwJ8uQZluNOpfsKdypWqN0Xr0Mkov1fvM3Uq34GbtdLpaxXptUI9FCBho
         GlFvcohOIa0wHsgy5F4jIByHfmU2dNhCCEOFX5a0uzTADUkxuU3KoNi2G3r9kJOxso3a
         vYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833032; x=1798437832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=eKxg0EIfqCkeztTC3bG+PYvYN60SfmVCrAtdo2BY2X7T67joeKb3duLw4Qx6iQZa1d
         I4qz/5+NfLnBYmC6a6tQx1FqzlWDfDwQKCeK1CbcvhCuNVTuNg0Se6rhn9cuwrPcHgEa
         Iqjj8qGD53tSVIgZ9BZcKHEOID9XPFdaYDZBB9/ZN6xabTBl+PumUHYmITbeY1ZL//8F
         6hrPHZUeKqr9lWX/C/uaHmTSF47IE8n9Qwblugsy9ARkxEXg7EYGRtX/d0/e3FNmKsqD
         p+7hxQnSVOKvBf2ZKAyfxi6jmD7t65K1jLtwhnEuhjDwxt9915LIqBiH/z70J9BLjN6G
         LzqQ==
X-Forwarded-Encrypted: i=1; AL+hErGpt36WEFQL5wd+TTyXtIc+8k2CGLRwN+Fyw3se4H5DpeJtrw9gsH9SUlS5nazV/HcpTLXWSSmS/g8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/kKIPbTAbtxMPJVs5D9HV5KDcXqt/qSxfN2OJTm2u6rMNN+IJ
	mZjJsV8CYTuB3JNzjyH4NG2I86EaWW6IJJ6QVLs8dmFuAF+BXhme3db3+iLTA0cUIJdgdYPlzy9
	Fq5JTYbSOQT8sOSxr7so+FujRf2BckZhnLjyN2aRKInNK+6SeHVqZoGqC1l7WZd0=
X-Gm-Gg: AZFdTZdt5lKYOGagriUmESA1eKLIeYZwExffTne4Wpax1gXp2JxzLQwOTrueSmY3Uj7
	ZPbDAjC9crS+LI1aauRPWvsUreqjXn2xrvzqG+6RBIRzptZcgeUloqJKscKdfFgH8N6RU6gTrly
	ecHtkYeC4+jX/WrhUBnjAo7qmZO6o3Z4PsV7/WgEOqjt1VYqi8gEPNaYGZYjQCqZoinUd5vHULR
	8ydPhhP0guGVpxLroPf5vqjlGbLKT02K4jW1YXJJqBqCM77OHdOShzez/2zPofCg7RH+MXoiFge
	iFlhZeVm0cH5SG3FAsn6opC7uc9F4gF/VHZOTZMugM0om3hrClqyaWOu1NZJ4njpkz/Wzk54mK/
	k/MDuNldtXPICOX5biSas5N3nmW3OAbCFO4YFmv7qPj9Ast3v2oVkZAb31NWthVT7/ZtFiortqj
	ppEK17pBaaBR4=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233663b3a.59.1797833032475;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SAMHFAuUExdMZp5WEUU9HxRYmvmLKj1l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX4oeOvIhpIUeK
 nSteWM+y3pOon9+hWkcMQxvSprQ0ywnwgs7UdjxGGNGGOwwxU7OMx7320g7Pn4mcTlBeKMUnVqw
 u52AE8r8WGFzyMsd+2Q1IIJWvCnRKqw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX9JL2Q0F37Oe1
 MvWz/BEqwGcP0egtoppWaMLcyKBIZkD4UG9cCXBKk4G+lthahsgV8VScGi2H2ch5XfFApKviQsI
 sYSC0Pokwv8yLaIYmHr3aOIuLzdWhrR2bk/Cp7Sy0AFSomZJeDb7253izfjZ6q9KBr0YbO6j7va
 93eE8XHzJ5KO3XNMWxTVx2xN3TOqyaV6DGOI6fJAhECS0EKopMoKX9j74+21BfH2hvljVImBmF4
 V8Z3sN0f62cLT4xaErDxlW9knoD9EPgqPgzQMHF+/s4CzliIGEDOwKqsmS0DFVYIXToq3KQ01Gm
 t7jadbzT9ncTPA9yih5ju5Nn/sePItY1qc4MaGuE0GK31dAeqRAfNy/ajENd2xcN23kQBoOGVvt
 EIMFsStsINFkQ6uwysJ+2ILAK/IUYHO6qMUmzAvnkGyJ3zReInFKfzD20WZoIa3LNceLx20Y7K5
 eA2QH/UeNKz/13p8hbg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: SAMHFAuUExdMZp5WEUU9HxRYmvmLKj1l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

