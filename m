Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241525;
	b=kGhhSovtDNry++eRniCFrTWkOLzq+Izj6AfM1FX6QeBBz5xS+kaBe6Ma8Q6u2zeajAHA
	 nssUQZQfonUdw64QKjm52Jzu5jmemzUqMHUpD+cAlBg4BLS9f7bCirSonNVylQgZW2Y/Y
	 sauA70nyKvLOzCSlNdKAN9sszoEqxYJzkLgwOr946ZUjkmWrKedXb7XamI8PK9btiESxP
	 Ip7AekUi5/lioT1NC56uxzvivdFpnCnrO2/VFMEhDuGXa04VwE7Vp/eB053UNCADvtlAM
	 SrRfA/78sIx8hXOgJD476LeXDd+GTaa4NZ92lWr5eERofxyyTApHX6Ju5ZJeviQuY4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
	b=IbkuY9R3HQxYrdpwxCoAks1yRNokhENl8i4EEODt5Irordku076g2hzWyA+7SLp/E5co
	 r3KtLecM0vWFul0HpCDUeuejQ4K4StMe32uSYqR3M1VhMNagNUlCEHudekLDRHTlYqdWo
	 lm0nEWD4AjWrE3u67GvenNALpV+8xXPQXS9NNucZkBv1z3wSU9NCqtjxuwwvObo1I+Kqq
	 h0TRiU9StUt+RmwU6CBj18LuU4P5eUDiX3twIQx8ey62S+WexfbhCLUIQx5aVkrN9qstT
	 AW2Qh97AuenDU839OBk1pAtZWoiU9fi4tQY3BLkqcJ8wOMRBg36DA+5S74OsGgpot5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF4F606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BdLY1569233
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=; b=Dbr7gIJKDlZsYpmw
	X6S8a8TQsEKau/sjFJvIO4ymqw/xKgczd9VduKxgTIAesKFmBO9XfF9vZ8XKvjRB
	4ZintldO1Ls7ZwJQJ/GER74EaoocUubZYfdfaJg3uGqu+aEZgEdtI28EM57hOdk3
	kL78Qme033IoNkumS1QoZDIV2zBPrWx+N1/0zgVvyGt2mKdcKFHdmYAzU1NM1Rrx
	JL2579kaSGULuUbWqG3+EO5iT4f+ZrXHt2Cy6CH5HWKpLvhBoL5k4R6rToB7cbhV
	a4ojQehoSGm2i9S5Q7WUnsP9b0smkSPYoU8IiRXP0UMC2Nbym9wm1Zm8yBeERMvf
	cWdRGg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0ccf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c4b74fe36so4402885a.1
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241523; x=1797846323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=G80PHmxu3wGTUyLxoWoP241UQW3FAUeb8lbnuIQskE84vvhuDVaE+kxE2oL6CyhmAK
         /oZsTIFPq2xR7OjddgFAaHMbXmFOspLtyds+aqiEYCYrfXVsgkhwqQFc3qoPZAX8ff15
         zgY81aJbjqiUnZTCZ36a+UNqC1nGGJRCT6REzXb5QLVbPx/posloTe92Xq/3gI4xJHrh
         sG2gGuDEATLyR0aGg3vyrckuRRG8fzMUgGi8VYzyAhdtxdXBk3fV11Cbb4HDDZSgwpWi
         jhkWozmis3xZ6AoLDqXPJ5TyupJyYYdAPqPf0jtf/op43p5yV/Q9KM14wnqRWiMjuluD
         oFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241523; x=1797846323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=fSbysdqmT0I48oaFPfgjG9xfKDegfwrkO0Q3BpN3JvDp/j8h8himD+O29fXweMfelD
         nisOYFRZ+0N86MsLO2f+lNUFSTq8jsqxFDEkgtzCZhU2kBo77zfCfDDnAK10S91Wgyen
         bUU33ZFGwkDv9iJZUG815b9iU3p+Lf8drl//HlPDplfncNFVNIoPwanTZfzowrZMCzFO
         T6yd0MIAJdroa/CG5NjgPdl+4t6XNOSyh9wL3NqyFbKBd6y64rrIAqlnCZZCsCuV7KSF
         UdLeK5ok6ABFh/HlV/mScSp2b8RRXIe1mVUoR7c6UjLPYWPCO6n8sUA2KKNYoiXI65NQ
         VX/g==
X-Forwarded-Encrypted: i=1; AL+hErG8xSJl+nMo5MHeUoQEchFtedzjdd3PATRA6XQtrotKVUXbhxLzNsvNOOLoDk1i6Q/mYZuwwlYJ2gY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MCAINkDiH/A3S4coAG+okkblWuNNlxWZVtjvQ/7isFMqNJaMs
	ltTIoxR/DaP6aM6xpvNS4k8pe/ps6jxvtoO6OhW0yMu9f1Vf+Z8Uh3Jv/cnIhWPhUPdIKD0/uTd
	0aOtfeU8pEJNoQ8eQIdBl9Sgwbggdvc76fsYWL9vcjremqANWVEjAf8VzWa3m75E=
X-Gm-Gg: AZFdTZePBdDoOTIwaC+ituU5ZWcSxdJbGlHMpyIAu0qfkkXIQjAmo2pt9T2phRkoCEY
	4PUZw6hmBoMEqLKI17YC2QJRva2JnSFHpxcU2fb7KS4Y1FRcYtY93e2mt+MVAkMJQWuMtXII7nM
	gFvVnfdNf/gQ4Tx8bF+SwNxFLhTikv3PkDrGzb4pGGrMQtMEP0JeRaleHEZSSML6MOsla5gBBgZ
	xS2Zk3lHx3a9a/agBLfjdmMW0QTyn0HuUNkKAe7ukpYLakuXJne+2bYv+d8BDhDG3AaTyhcTIEd
	20GbLPdCLq/Yjvd97Bdb58KTSvGdfAZMEwRkyZ98u2gL366Les0srQkZj5GnLFyk5SFEaup74zr
	9OriIm2MK2hfFoGJ6OuIDrM3K8xt+pHdkWIsJJISIRr6FC/rPVerSzyGR4j8kHr4rhtaxUdI=
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476778285a.5.1797241522674;
        Mon, 14 Dec 2026 01:45:22 -0800 (PST)
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476773885a.5.1797241521967;
        Mon, 14 Dec 2026 01:45:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f190csm1825953a12.29.2026.12.14.01.45.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <a66d4f82-dc95-46ba-968f-8731102a1e8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:45:17 +0100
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
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: a0gF-tGBy-e5OWwyVkdHEdGeinD6BCTl
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbab3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: a0gF-tGBy-e5OWwyVkdHEdGeinD6BCTl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX1FaYDq2YvBqy
 5z+KpYOuWfPVLejVMKSAlKDQOC9u83V7r6eHfDr6uPgVK+9Qm8jfwmo7/oErKx2YVtVu+IgnYox
 5kKaAwiJRVhc5FsLgug8cq17eJaUX0NaYFfFTX+weh+VFmhhu4ey9QrwfZuPIVkGbedmMvh/UiM
 itt80DDzzHxU0MrzruKUW4vjSYTr9G7MFAuTqJztjG1e4TwCaj36zBwft0v/FqpaRWm2JgeL8XC
 vppWtHL1WKJZNpQBBGSrKuMnsPTMvfEJPNH0f6Fn1gYNp7TJSfL8y/Mbdg5PQI4AhadaYomh1UT
 p6IziAuXYVn9LDVulrQ6t32XdBZsJ7NdjM/KnVwqvrL2lGYNX5/8R1R855iLK7r7C8ob9rSijdk
 em9H1A/sVXtsZcD0v4WHgKF6UPs77emFcYEXREfjnp2DlGcSfPtY4XPD66EzvBON3UJ5HuA+97X
 bxoyK/YGn+gdtpvKSxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX2XKQ1rERm0+y
 3E3VX01ooCiOvEGk6/9S30hQYEleYDN5AB9AQMN9oAO/avhFcr0iMkg5r9Ih6KBU4OMg0uBfqFO
 nSFukFnjsV5J7bBrfPN/O77rXdfG0wo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:17 AM, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
