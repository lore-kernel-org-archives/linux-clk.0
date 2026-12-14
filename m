Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254770;
	b=xfPjFX/VvuTDdX9nWS3tfH5Tj+gHE6JLeG+7lRVNBEMBeMi0pUuX2ttZ1aXOFqddm/wo
	 XyrklUAoUBoVwK2UAi+I+otlWcaF6uiyDzXh03yxSYO+Ekq2VFVKq8lciCnZG9QL+JBxf
	 q1ISwj7R2UdqsCs4J4jjNAkLq8BSvfSdxuRe2npU3Gxa5VTl/EVycGSnlU3nqlbBVxql3
	 OBZBgNAP8TG8Tm2nv9nQsVJPvUjpgi8lRHMjFWqrTo7GVjrBponnHDAC+zodoS8hivEtQ
	 u16Fk4VoVe/DZCLIrML81OgkWB4gAW7w7s34NnpBrVVJlm1/aCMXm+n5hMaJmIKiWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
	b=oUdvh69fhMGNY8qHVLQdyw7u+WVygRrxb+v2McreA32S+1pkpE+Ekre2AsngPY/ewvWS
	 Z7fecBD81XXC/D4Ly4eMOhYa+kwRH6zYvq62/SajgEPPn3vL62bg+u7qH529V3cH5vbBY
	 CIhAu6pXN0iB/sfEFo5HvmM/EKaTgPkloL0IoOfVcRtt9RhHY+LTKj9CapqNRRtq7XMwS
	 wk9h4J8WMBFUmpbxBFR+w+TTONWb43UP6+0ZjiYi871XuEDVZCNVH9RN4tsayWOmqZvqA
	 ou7KIrBCrzXzDQa+2fdrmgn1BPU/8XjXxKHMsbJBQw9Xf4+iWvM69hqMBRzbR63JGeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390EF606A685
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390EF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHRSF802771
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=; b=OpgPFylSOHomGHPM
	QSzHIUOcGz0LeS1o3IeSeW7e7BsVfZ5Muysoq8MoVgaSYKQv6VPaXrBWOPAkJjWO
	w0hAK9iwYk72ks7WrbI95rc4p+s8+HLJc0gqBkECn2FfwFyxMHUPKPPbw8SA5lA/
	MKGMXqH7FHXQ5Z5GXAVKtrC1Ly3vOYZtvpEA3B11CRcEufoA46Yp/K/15D5WS24s
	0f/zqF8mJ4xMqoiwODBklDOo+Z6D/EifjAG5qFNtcw8uySsZqOK2JKvCcPRIcrHz
	Mnmr93HuI6sMQOWJLb1j2bSNq5nImCdGwth3kkOl/JVPSayBNQrXJ0BHZtByPzbK
	V2oOyA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxph1pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso31118785a.3
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 05:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254768; x=1797859568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bZugX299fn/bR9HKbAHRo/6jVH3tFFVre+sF0LrZ2zPQ0IKFYgmbW26QqrVVQa5aW2
         NDqPaYlReMhAfkXqZc98pgucbnoaY/3S0CxeUe5HUX+IHMcZ3wRYIiggnv+GdxK0r4OT
         y5fBcgsmQB+UU0RKwuYmtjS5oy8HzQ6E3i0xtZgrsaiwsAimmvl+0cptj3aouijJYcAo
         /x4EQX1PTtAK4Fw27vHnUZRfH5H/wT2iTFEhsxG6MBepw1XCmBqhvNNHlIC+3X9wwYMu
         AOqf4i1Rf8ie05YG3kYtX0B9mx03PoHAa6NIimjTLhzw3F5mK/Iv5SflubqWzsL1i59B
         Opxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254768; x=1797859568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bXzN+fMEH/PxHmyNJSS7sYuN3o4j8n31BN1jZFgmQ0HSoYRGf+/nhvC70Jixs/o6Zd
         u7OPKAroxkPCSzKdXnGC2b8d1KyIqnKH/FrCPR+Pp294TL3h1UR+9eNj1c5bTvq3xFxh
         g4aDjuBfy7nEifAWac+5YyQ6n79eBXljj5FYolFgokLcRZHvzjNZWURGCX/v+HJhKQIq
         50rOiQbQQPFwdQmHBkPzJRU2g+p8FRCXvNcWmGf1IAvHSAZ5FTQS5XzRJdiNoZGQuDlC
         GdTZYtuZ6rnF+gixW9UysK/KdSjMiSkD/uWgCWHT4/9bhzeOQNeVpy/28iV5RblJU0fP
         isWg==
X-Forwarded-Encrypted: i=1; AL+hErHFIcpcJk8VGN2ENpZtehwnrANJlPzbDkqGFe2W4hGxdah9ZjA4/F0AV+rPb2KdeQgoswwrnBdEB+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x4U3lraJqxeua6MaW30YJ1uUFUuIvFd+vr3vptgxIXaVJIL2d
	3BCLysWiGOJkU47QZ/TVzOR94tfNtEuWDAPmoK7uDTqaR3SOo+UPQ5oYGQyIa7fb1q+BnBTLx41
	iWj8/DKgqzjJ/XZFfbd49zQLsbxAYy0T1Ls12rKpddJX5PFcfVEadBOHAeNN2wV0=
X-Gm-Gg: AZFdTZcqdxZOE9oSjcenqpnZ5uWZnvcGur2ouEMgaLt6fKaowgXwxUAoe++YNpuMMUb
	liCe9eZCg17Ld5E9w3m3MmgjUXYgEggj/1/GHzodZWU2/xxlWdkkdXzl916D/l+QrNBNqyV36Mj
	U5dkyAErUCfpm9aTeUctOv1pZjFreXIL97p1xHpoBDvEosOQGTlUslgS6KkpmjF0EIZrRJZixMa
	WJVYXefBIcVNJem0MsIKC3GkNktpDRcqe1/g2FumFeQc0jCCSSjohGRZF82+pkhDtaEXgaKbrQH
	0TCwQZcdLVlsGAHyTILfVI11JXAA5FRZKvtAi0dzzFzbdyj4LXFD6ChQewxFrzInJEvc1a4LYGJ
	RSTQtfxFvw7rPCEmLn9K6se9P0eiuLppMzKd2WPa0e4WNZvPd11qo2U+xT6jktkLd5fOmHPc=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589481cf.1.1797254767600;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589121cf.1.1797254767238;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm177465166b.24.2026.12.14.05.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:26:06 -0800 (PST)
Message-ID: <fb923a67-5df2-461a-8da0-ca56887fff90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:26:04 +0100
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX5rAN4sQ2vWAB
 qv2cso6TDom0VfJAo45qVAhDXO+CLo7nwsKuLD7XCxLMKHH0FvnIH6KvzT8OJIPAs4S7ReDIrVG
 fxtaaXj5xCrMEl2epUQu/VLwyIP8Jh3DYkrznXcMMbcwBuCyiPToNHrXrMmWuieFeV6dfxfamQH
 +lewW0vZD/8R+gZyycxd41USGJb5daYoiHkcNUqOj10i/mebOLux46CvNsc/P4fXtQIY8kHB05u
 ruzQ1YHopga3x9u/yBPm+J3KHJXb0C5PaaHqHlbTcBIhnm18j/IFBPaVcPippvDEZs5PMO6GBjk
 YonQsYrHNIV3WMb4jEZU0AcYRanTW8rLGHZxY2zCKzUxS+5efHzUkQcZCVtJeOEW/VuSV+FQ8Qc
 bo+XePDZCkfz6J8nTtiih1JjW+YIelOEJG9bZpNkE9qWvt6pIS8xitjBIX0B3ZUTtNI8TZFVCmm
 IbU3Otr05OqX0+FZUBg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fee71 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KXGLyoiwQHmIBpZKRX0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: EAPmq-F_F03tLteHOrCcFLfaE3YkTH4n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0hHmcOjsnMHN
 8++GAZEOpCfitZ4kKFdQ0bPMlowWJd3C2reg+OqtQqi9XtEA6yjKiCYcR9ftfGUeYLFg9s6vclF
 dTAbpjy2pnFUVlpUD7Tss1i8RDUsgMI=
X-Proofpoint-GUID: EAPmq-F_F03tLteHOrCcFLfaE3YkTH4n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 12/4/26 2:49 PM, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.

No, the current table is correct. The div2 clock definition is missing
a CLK_SET_RATE_PARENT 

Konrad
