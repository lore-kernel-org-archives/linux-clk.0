Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640177;
	b=TOJ1EFtDa2cCRxqL9xf4dHHv/efMPvFE2As+KFvoUPVE2+t7Pi+C/uvdvfZIm3qxACnN
	 ghLXDyQ+vyf6EQkosMwGg5abwf4BNMZoUXmXMxSIE0RTrMXxeEcpzIU/65w4z+OJSwT25
	 J+BD+ID06ytNgN/SlnOzX3Ue9ya8WHeJbO+G979bNLdFKXpMXuhPe6dcIUmi3aRHUg/cs
	 k0xb3iWHxeJQt2sLkqd9dnvxQqoEQozK9Ga4KtZiRnnulHEvOoyOHI8/JbA0HIAWGTW8U
	 PIDJkOwgo/SJgPValcKJQxDAqm0oRFNqXVoUpiyS4tqNZM/O2fidjRTs+fyy9lYPJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
	b=zS+kfX18NktAIkfqIL6ci8u68dMj/HtcY7f1fHl62QKJWEERDig71dFSDhqoBmnSwlLB
	 HQWiA5V8sJYhHtN87r15/x9a79okthH6HbFWV4hR6HihzBYC4K4ryASQzJIUHlAM/zU4J
	 HzCx0vcZQbbUT5nShF5XXD769Mfo7FGPVi7isyrpblmxbY8o1euAajFvzCglM/YvBKnZ7
	 vbOrzTnodTBzC6aUkASgC0Q0FZ2U2sAZbcanqm/pIk3zW8bxRADYVKJ52bPTTYParwxJu
	 hNoLv65uXQuKuA1BKs/R3ZGpvhAW5bGp7bM0gAvNb4Z1hjF2uhovScVrdJTg+NlPz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3B6606A321
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 10:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7Ha840467
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 10:42:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=; b=aCEDU+zQ63PX5Dc6
	wdDoxG2Ke4QVC5EN3UY61dQjMgaLT2rtGjQ/nnP//jw96C7P9/EPouw1oC2Ijh3g
	ScH9ukI5LdsVTGAWPXiW7jV0sjcEvFQ74dPzmkgONJ0OazGayEsQ5mXrCG78nf5f
	poghe2ENS2sKCUKHtUlUg/07CrbGgRTdep2wlY40w+GGiCiyzVthremhu4xQw9Lk
	kYL04kVJa9yl7pEpFZRgtW2Z/ffu9VWHtaXKDFTvaF9oDBRMkTA45eIylMMPTGpe
	JxKsPfKJw2QdW9rN7RFF1XSfo3FC0diCr9+w+bbIVJjeMaD/9cX8XYriD4LEbOzU
	z+NcLQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h35v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:42:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5109971cf.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 02:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640175; x=1797244975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=aqXXvRfax79lLkSAsE2MNslkQFbXOe/564jWo9H0C4JuetdzlJZ/YJTqLZ2QXvuz/v
         3by5g0u7A0R3yGnpsbri/OIdajrIHiQlgNymScZcSz26cxOHfSc1k1Ad5ZAv00zw/oQU
         TA9EZY1ishjxBHjQrufGlNn9DAz8p62nqKns4O4GHCvSpTpD3cmafMqYdTNW0KMLVagG
         9G/MgV3v6E9q6HCnZ1VUG1sFRQulv375XGpVfgUXuMDq3PmDKnxSK5Z8jYe5eAfo+nRB
         Jj42useUDTNJ0v+XKJvV7i7dKITSXmSOnW0RhriUILiRpTGZDgA87iYJccEHrkfQMXMU
         4kQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640175; x=1797244975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=Y4d4h65MF1MnLr5jAHQut5WL7j/6hFI0ngsZxfUVYW+OXrPcrt3ZHjXh70KGyc2+Wi
         NJoXGlDAJS8uuyg3ZQGhVmR4naR2JsVU17QCHziq9imcFH0Rue/hhmmKEK+KoNQwuz1U
         xTg67D7p7j7ahN6Rwy8KqQKgMNFRWqx5MQYe6rLeheJSJUSIpLmBTcgyV9W9NkF4CrwW
         yheCcGcnhl6Y8UDl+Xvq5tujghI5KRiqXih25AzZ+Y9u9hYPNV2giFSwRcq+zz6YyB6y
         xtu0QW5KEa0dln92uYGlwwR0OiqY0MUITX5bFHtzBPMXQpcM/GETLiq5T/qdSEtc9ynv
         PNUg==
X-Forwarded-Encrypted: i=1; AL+hErHg8Zp/7qIwfo6LueHiVphE7pIZvqNK2ug/kudIsQtcLyHAN20XiMCVl457LgBwcvHAZPP6z2z4sPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n53ZEmBVozv5MAgcm4pmXz8lapnP2k5CIJnJR41+J3oMmQp0n
	ccH73TAFdkb7UZkFagJoVTUeACkVaD+1crFDkaRwVUv63vATnO1IT4m5+mZNEIGyLESiKCJtuwE
	hzKhyvMibJxoqCJVxA2acu8m+OVwxPaCW3WiHwN8E3z7yNMrCW8V27NCAMmkxSo4=
X-Gm-Gg: AZFdTZeWb5o3LHOo6a7YOrtQuj0h0+n7fTGaljwoPpkABCR1tHMmAR/c+pz2BmAnQff
	zD4Jb/dR/xeBUN5NbqFVZZ0dXA3Pkthq1Vg5ntG5LIE2z9+Wz8tniMMBQBR7dYHkANrkHplin5W
	KRzzjO8XK9Ll37ZPb4ubMhZkYBJsR0goNu0djV3TqhOPIhTx1z9hbaF7ZgtwissOxyAqaK5zhcP
	p4+g+U5pQuTZfx91uNfDcFElqE5wYNazVJFJoUJCtz41+xiYeuCWQYHY/dKH3qj0tuXqBZKP1z1
	+J/Wl056wuHprNjlSccyT4m2Cvo2YWxAEcG+vZOF5hm6WwizVa74ioDRvQGLAEkf+MZdCSF+3FW
	IyC7MLvfJQAMlK6fQVz8jvqXfXvwnc4kvTFLxsthgNbDMUWhWw6Var97secNcb4Q+Xs+9dw==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290871cf.5.1796640174886;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290481cf.5.1796640174234;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:53 -0800 (PST)
Message-ID: <98fcf495-b9c9-48f0-82ba-6312fe2ee23d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:50 +0100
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
Subject: Re: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXwS9bdTIcRKi2
 ci4olo4tt0r61khbt1DTLD45fm3+2SimvnEvZwIkQVquoHIIAwK/0ov/a3Hdq5s2ZGib4MH32z3
 WwCcdj3T7RRoKdRK71SsOPafyZsxpC0BvdJ+Qvemr0sPWRGYhc0bv/oTP0Ia2e8nwFkRsW+dqY3
 idYTtUlvP9W5V2BZUp4Zm6LsV1EXjgfI4EausCIerInBzcWX3f0yLyCH+4Rcg+vSSvYIAj/myDO
 QSNrHNeBm/CjxCY1zqTKhxFw5CrkM3cERhufSeMQTFP8RcSwkbO9GFqNHn7UI07a45Uz0dek+Yh
 vFa7kxlftk7FDDCsQrpmODp/zeu2a2qGOB0235jwKsUQP2SjAHveSuzN97CJQULvvSqzvORhzfx
 G3Lz2o2xwT5KwUVeWgqYeLThF/WPS2kDE2dxgzuQ/KjRlI+IBmynL3PCKGcmMi/Ys53adM/Ir9X
 /rbnIHqExnqpucUIVww==
X-Proofpoint-ORIG-GUID: oV65iQCGmvk-Mp-5sDwSAfu9ZJedyf-_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX63gMedjeGar7
 NAkY3hiqL0K8k1BwbBw/vGCHJcSocRQex3yrUz1KUwXjDy7SGWCp16ftREj56uWzUifmqvjqI/u
 yHGlSKOylpwFHBqzebTFikEmmXxc1OE=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168daf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: oV65iQCGmvk-Mp-5sDwSAfu9ZJedyf-_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
