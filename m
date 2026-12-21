Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860082;
	b=Ba/exq7j9cwyqYdZy94sQ/sFDX4yBSn9ZrOeal9SNWfdHKXX4XTAh/QR9TxAOGa5lgTy
	 qNItaCJxZWrcWmuaAQX1JgeIcRbb1UdDNTLtG1ocOHTSKYGU8X68t66ZYyZYuUWn0LCul
	 QW+IvLgDHb600wryIHbDgszDgAaloCoeUYpjYSJaY3yqO/eBO29S9dh2s+bwro3aQLqxb
	 CLvBp/KkXQ39fzBXI8byPBGm9P6dVsYM/xd6CeROAeYA0P1PtuuLzx0zd6lh+pxeHA9cx
	 73zHfrghJZxXmU6twHguGGOrfvy7dOQ1/b5zdPz56DVq6oFhMixMEBOv9Vu3iO+HkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
	b=aFExtPWN+dJvKotQqTZ7JmoQADh7TGUH84i/VFyYUYq6Z74zOT7UkmtvdkLgaEhxGIYK
	 H4FJQuUBPbw6ehfsWZGHS17J6eiKj2wlc7PBkbHX1rxTQmxkomuL+hJiz8FKclgDN9fxW
	 vYWRR4ApptNCXOa6gsp5Ikw/h+5gb7GrbE4rdKdg/nfDJpVWHYvLe3U3mmDPZhoRGrTR5
	 FoH/sScV1gBB1rwkgRaDK4hh/ChXEfhyNVycCzdHHDnj0OdZbhIIWZIRaQGv3/Fm3DlVE
	 curQmZVZLJkjejHmJLfgO7YPt6qdtXaWPN6mQIPmuTr1grKrnGMNVlUovzAJRKebtNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GQEi/XC/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPrRJCre;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601A7606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601A7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQEi/XC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPrRJCre
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUtxc1885934
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=; b=GQEi/XC/P5wFelsl
	zHgqvUS6K1lNe0LqdaLZtqmtQoesPcQDDDS25b4/JKYLsJFEx22nbSmHrrnC4UOF
	BI3BzP6Y4BEn0MIrdL6P9+++tyu8yNPzJuoTM0pAdATyI/4qLQRYrHzEYm0aza29
	XhCZg44XGlsdVD5lCj4jj/mvtLIhQ5+qAIO4QE2m19R6hI3k795RpT8ldI5uoP/w
	otOdpXdkof/wgW3BqK2ikUpjgDOXSnis2hpV9pLyckfzhwpUDkWzOsB0FF2WqUs4
	dyl8221LqCwI3RazLWaAYvgJQ3Bsc09p+gsjPxBsh0XidB5CmiC+mk4pZLa7SBdS
	nJNWuw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgujp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9533f80dad2so13980485a.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860080; x=1798464880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=IPrRJCretSK4QkQ2RZvLekfgGgTkJUO44YZvjmCpph6Eo/QPz2/+x8hIV6orKSir8r
         ZJ1/6WOzRbrGMgFveISqLsF6eOqpfTpni8It3hkui0Idlj9i+GaTxgncSlPDwGaYudAq
         rMSNv9OqI1R3I/jjPbdgm9x9xLAa/9umKC7eBFFwiSJjtP5foY7MfxRZ81lfQ+Qj+kZk
         4munMVUUIKpSswLQ2lXbZ/2xpp8B/qyw6bbu+R+WkeqMinWkY0xiQPoHgdv7gOvjAfZ5
         Vtv6U7TSiLBO4cSfiVVWAYqDaXJiWLLXMF/9HnQ70QXTrUT0pZnY0HIsiiynD/BrL8e3
         401w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860080; x=1798464880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNQJfIFeTOqUhXM5zDNhSu6ZcuDq8F1opmhg5uTq31g=;
        b=Fua3EXceYCE9rDON0Ufj3DQi8ZjBOkgnYTHmahvubilfVmc+3Gkb2OREEOy/YeZ6Qz
         /X3dEnNzhoumvNZOYlcdmk2SAFLkOdLb0a2lpu+7PMCB9HusPCfAdOg1UJv/6Lg8XrB4
         M00TZ4mU1U62843St/PRYIMzZMOGsmm3cFeZBGfcKcj38GlTg7IG4TsWzkajBS2iudVQ
         r2xsUf4xs8xJ8FMmV4QF0jVLI4BPt15cwDPisTBwmM5Sf9c0fqTPv9pXfwj1ocOmu44H
         PWwMuYrpNiOOyKPJhiDoH1i4pR+bOUMCKiN1I9G5EWBZsEOIKEgUvlE19gjeeDpA/q0X
         XTBQ==
X-Forwarded-Encrypted: i=1; AL+hErH/r4vqbCiC92rBLeu/itSc2dCeulhWcyyGFWIeoLuQlC8BCdytgFiCgAlfhf/6xAAFSOOJcRuWrhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnVVcHf2V62cBWmO7oO9F+hziKm6PSdAr1fYbwlw+UnYbTa7ha
	xQZZFE/gVoxib0PM+dv5hg7l06rCp+RcrxEpmNK4VPvacWbpzJ6BPjAr/EPSxKBJQTmmUCCP7jb
	btIZv1EEtdeB1h4S+HQi+Oz6g7/nvhN/TtxAt5/JgMqNBJNEhow/3Oj70HPVvaGA=
X-Gm-Gg: AZFdTZfXVm/BhCkgCfj08uLHYvwia43QbWJLiOpyHC4qU5I4I1QtKQoevHqg/pDFYZU
	pXfO+rOw/gqJ36jJvZqzKquAJNzk8mQoAyCEtBUQ2v0V7FgjXRH6ELKUnkBHC6y3U0EKq1aObHS
	jHpWtZBsz5/u4FpiI96s4ggrh/CdCZza+DtJKnyyWsQeYYDlCO3b37fEuZXKcqW/Y8RbfhzhlrA
	sMYuGjZE/zz/AnCaa99vtZKKzM9iZITnc8kcTlbvRfT6Wd2No+01+faHf2ToVEPS3yltXyPP8lp
	Th3aAflSY3XQfGu8s40XYQiQeKvH+iwLh3BxBTU2+LH7kWg11hscFEO0SBNQB028aZyWnhWvKOn
	UCuFzMMRC6vPNJlmMqyFl0fWffhTti7LxBEtykOWsNAcnQwCv34dhuqY4wapseOvc0yzyy3cOxm
	mgbj3jxw==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39641385a.5.1797860079597;
        Mon, 21 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr39633985a.5.1797860078972;
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm1949138a12.9.2026.12.21.05.34.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:38 -0800 (PST)
Message-ID: <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:34:35 +0100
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
Subject: Re: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292af0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=etvG6ygxzaHog39WdZsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: YcsD1xRIvQ1Bj_STKyfhoXNvZ1utwM5s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9KevrdkURbT0
 wpEr9v+/Mr3gZfiNJOwvYIsG/Pw5NM8zlLewHfPWuIY7REybRyzpjV/62FArVHSbyhnHdZfrVi2
 c8Sdw4hSkyt2QY60mGVFdSYaJVBI9I+d/QAocL9Necp79eUzXrFxhHAbA9Q53EeAvKUICvslEHn
 kUB2Atth71WFoGlo5DdaRwAMCtC/04qeEYYcpta0TDABrOeyl+EdHCmyBSuHUrBJa6aVTdazbiL
 8/fXYDP9OGASqVmdBPYrIUKvlCcvlL85hT0bq6v/QIO6ZsqAmJLzKyq3byEqq8a72kO1BB46KGI
 MHQ7vAdQ+CAX0sjoZqjV/LPFrOp2CN9E/g0iiYM4lvVVG840iIwQGDLIUSuK53jJijZGPJmkqrw
 wVgHmGu4cRKDTDlKydByE1V2HcFbGen3Dc/Ta7ThwCx2B0AkERjhCdhqKilXoPMe6wVv3L6oK8T
 DiWmYdCpIJsVw5cVYqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzaN2KM7bYEZu
 zeWQC6BsoWwxPBHHgFEsa5TKEbaIHQvHGvKa09afJqG2mEqRPtCOEtZskr0oHq1lKV5oepBnQvM
 aiF/yRnJTeSQNe4DqtfQY/Jn2KJdML8=
X-Proofpoint-GUID: YcsD1xRIvQ1Bj_STKyfhoXNvZ1utwM5s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/18/26 11:51 AM, Jagadeesh Kona wrote:
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to
> fail. Fix this by explicitly voting for MMNoC bandwidth while the
> camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
> and nord platforms.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (8):
>       clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
>       clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>       arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
>       arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Please chase down all platforms where this applies, I'm sure
these aren't the only ones

Konrad
