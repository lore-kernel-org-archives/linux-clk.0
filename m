Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507064;
	b=1uAluyfvmbT/gn6j0EaUi97ZergjG3eAtEcBZPRLFC1BWg2Gsjl2iUdcWU8sUiybNQeF
	 lJw1REtozkbtfcVCZFfNaRclcA8Gz+YHfwWj5QuM8mnVcre3UAF3PF7wSscr4wDh40noc
	 bGmbTD9tgfl7MfdFdHS8Ahk09QDLpAmdzK4Jf2Z/HbXY9vHeJklrEupcRvq73Sdtauk0u
	 jyzTU9D5igXBi0gTyUAri+/UFLdiVV/gnIZcTrFnGEQyeBgDIJjT4cEt3iCl3bEROtfug
	 2lvCkAzPya8VkI8oPV+X3ggoKetYYwIDQ8tvgrj8iFcqiDuwKQDomv6BGLdQd5Ow09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
	b=J6vewXPIZeFPStfRFyPcQMbSPZyM0s3dsZCvlaScFFKyMp3nlADC+S6SRW/S37YfMfeh
	 LkWfm/D/z1uxbEnGOcjyAs1maKVYUSWpjybiVj3nbL+RYDm2BVCXfPhQ03qL35u+tivBg
	 JmQznNbpRqPf8fi8mw9kAeNvvvGpCwSS3l4HiX6yayv12FF6mEb+rlxhwGMh1Rtj5aH/R
	 FnRfmn3Xth5cH4enLw0x30rnhE8CgtTlHE5dLzo1DmytPDKh7AGceUf/K+FF3uUHen7rF
	 OroyidSpUumJjXMyShJ+VWjwxuygrRvp0b4t7Lay5Vyx1HBFqMakQdrve+ZZ8G064iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQWqiU4A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hU6gWIcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65490606A322
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 21:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65490606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQWqiU4A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hU6gWIcS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K66gu1784316
	for <linux-clk@vger.kernel.org>; Sat, 5 Dec 2026 21:44:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=; b=UQWqiU4AsO65hn2M
	cIj41WMsDerZcg/le3QgLuvA6cEQd62l0eNHyTsEZ95CkTcGRp+tCXfU5Kz8hg/b
	p4M+A8HcLznyONGnOtWdyIio8/HLJKlPq0D58uiwshuqB+TXnsSeRYK5qJ85ILSp
	Xn08BEJuEhWU1F9NWfdeoKJUEepNmmVeof4WG67QOtA99WFar+WIdpGPesbDAB2U
	eVjX1s4o188Zlj9B41jc270Akpwa0YcPDOrXajXb3jomtdVjHDj6cPb1zfKJlTSd
	tbXnDGPzir4GukzsWnA0SJzFTdXhN1L5Eb3n28/kLDZ+qYKVGUOoGx4B/5uacRwk
	PQQgHg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8a5vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:44:23 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99b8fbf29a9so290860241.1
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 13:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796507063; x=1797111863; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=hU6gWIcSmGeUwIuX5uItiBk2HRr8GetM3NZz6K3tofUhoAyrhx05KXlr6dPsJ9XZ3W
         v44AhucpYEzdo/NtnZv7birG+mtDMs2LQ43ooilBYvXonhUrHo6PcR6aF0LSJtUfbtyu
         jIunahTI2AcNxASkR0HIClSUoWTRjlOvbtzQUqQVkj26TVJmZYyZvzeQY66rh1+c0OyK
         UwsnasK9lfWhxns7l9GZkh5Gw/O6ueOi6J3nPD7PS2PN9Y/EwFKX9nSHwg4rG3hkvz/p
         mCvt+rfsJZZJofPgs22K+aN7pTXVNvH2Wds/rnRfhyw/mdkBOPWIsj3c42uAmFgIXdTy
         foHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507063; x=1797111863;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=BGQAMnoU92yerejwn2A0W61y/xYMeeeC6appkGj1NcxH3Ucmdm+I5MDKW/cj/3PGME
         WjztARqnCHmGgOY1N9fBPlHLYP5dNxyDZ+cRFr5eMWnUrbXQHmNmtqk3v5qXdQqxsEsj
         AoFoiz6XYHUSV0QoV5v5RvuD9U4Yii2D4HDer2MYFna2cpMd8JzHayD1ONzdM6nzEBpD
         ebbhzDKCY3yoVeoQfB1yXkWPzktGogeThNma3tQsfh0NN4hbrdMj4joeYJ/RvlS8E4AP
         8lYajuWHaSinmKsTGym+cOpt4Exezt7Df7gYFnC7giblPFB2p4B7oe6X+XXDRPKt/vYD
         8xXA==
X-Forwarded-Encrypted: i=1; AL+hErFZVThL9so82pbLIpCR35JOC4LevjDnuq3//t8uNMUKaT2c8U5zsABqqiClPnLEb0Fsh4HqwCTQXs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXnCASZiiwvW0cQM8/Dt8iz6MROqHtDkGTtMztDl4bim514X04
	swe34w50qSXPtRfdgWCtG/qb6zLrtfJ3vmyApnX4eKveeMOUvv++B91YnAILZskB1ZPzT/SJJrb
	c0oaG2bli8KliWUG6BHb95SOX2R/UycdXOtRJDKwbUFpE9pv5IIvawYVYHczoHJV1hw0e3wI=
X-Gm-Gg: AZFdTZfo4JpVQ0uen5UdqgDjRLBIlbrDZDI78FVr/a3YCP4Z98CEPQEWuEKWySDkKy4
	yvssGKbyPVrMM+tl8tnREn9ftAeOjAdnTgBgusOh+Rl+QzZr7pHFKelskP/nhE9WGeQHpsVR1sI
	RGJ+FarjGM3ovPOUL3D/ehdLz1vDN92gRWiIL5nvOKHwt2LBnjpIj2kKf+ul4C/4Nrd3Nci5lJj
	uP6nkWrebzolf94m9W28Uxlv2Ak1Cqnu4a7ANuh9AmTnerBRnjTLsZSq9FG9xFLoNtOx4Pj94YS
	Lat2Nvx31/Pe2xW5qvO4Rt8YCqSV7WtzAVFWkY+aqPGRhd2yptMm+na8VSkewLt3Q2frYKIhLXb
	Xav7wtQeZjoLbEHO/Z6/JoYG8SMz3bTTMP+5e6Kn+0RCiG+A4oEzFFl/0yIjJ
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374936137.10.1796507062341;
        Sat, 05 Dec 2026 13:44:22 -0800 (PST)
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374919137.10.1796507061689;
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm13469506f8f.52.2026.12.05.13.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Date: Sat, 5 Dec 2026 23:44:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/10] clk: imx: scu: Allow untainted use of
 driver_override
Message-ID: <egthmfk33qbnlxf64dp2fr32er5jrefkuocqmadhpfpsokzxe2@yklsitjlnuyj>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX1l/xPJyNs8HA
 X1KrkyzEu2MijKqWE5XOpThGlYt4elnDJJWLvDgq7LJSEPWmYzoZgMd8nxdV5hy6UMFVsL03bpH
 LuuBVyMKkfsOLrjOnoC443heMNsOaEM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfXz1HCudK9Gog7
 UDYR4D/UACD8Gz2Siyia3Qn02d/d1g4akINKW2w6U0dH/y9yCELcDTVEvoeyN2FkTkRq8BnRkMt
 xMc+ncvaG0+SAsT0fbEnA+3snbs6TS0JsZvbJlk4/ejmT9Dv9f/TLnQg2MurkSwY/wVAsnZzLzA
 aWZzLxcnnZdbYTejDd7Zt8iOGk3uKOz3HcO0aHPKmamrRorvBwIssIa/BwjyXzbcMhbajbR6Sgh
 B9O3MYVDcH7hrED9ERDri+V082B7T2c1/Fdgnu1Yj9Vuhk5a9LEbHiRrln82LhGVu11nmhVg4+5
 5r77mzaDZh2HODSqBuVKFHGXATLyDV8neX7ODDNtVmwNFxEMkLG22bHRfFgTDJAugrdWx9uApxP
 pJFcvOJBkBnFJiOyTxovj7xJbB4KeYtRWPc3k/S6WaQxOqnH/9WIHTlHcaEkJwmaMtvpyqyBxe5
 kswuxTbqd0pav+q6rAQ==
X-Proofpoint-GUID: lrQF-eD0ZLqClaipPnXn91GoQzUDOSdA
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b1485b7 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=4BIntoXic0PzNE1Kr_UA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: lrQF-eD0ZLqClaipPnXn91GoQzUDOSdA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050086

On 26-11-20 12:11:08, Uwe Kleine-König wrote:
> The driver makes use of device_set_driver_override and so should be
> allowed to match via that driver_override. Note that the .probe()
> function assumes that platform_data is set for the device to bind, so it
> can very likely allow root to oops the kernel. This is not a regression
> however.
> 
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
