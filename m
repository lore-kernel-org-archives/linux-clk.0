Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848795;
	b=oNugBKoxuozxUqSFlInp7+6KDDgnffcwj+LGmGDvp+8+1tZHbfDYOsz1v0nBNgbvRGlF
	 YrGnD09dYUqSgU8FKSKaOeeWVOl3ritynSozSjsoaMdDpokCdELcQzRqwHF1yLeskkDeI
	 P3MuJ9SC1X25OYlN8+Ju2v+zGyR9uSjgD8BgsyGrt3DW/wPm+oFS7hTdvpRjAb+tPyX1W
	 HUSlGH/VnZ6ttmMDVZHs25vKGheIKbqVKrHt9AAILvxoFsQwS19c4Gw4Dpvn07pdLk3Fa
	 ZveTvMkHd45Pg3c8V0XznFx1swBP/Tro39g/snoXmPg/mDU78bRRnUtll1hrpzqjtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
	b=SWhxMAh4h10l8Ud6BIENeXBYnTMxh0qNwhZiLwVIlcQPYUJcuilynqbewQUDzSBCcGQu
	 6ERcJTL2RD3cTAdSMs9mvnTgIwl54Gehlt5+H3RBgQ8jTth4P1PWXQUWMAHS3JREKTq8+
	 J5QNE4ziOuFD55IArmOh9xp1XcagTnfyJjtsruuzUuS+gAI0NiixKjKGse8OX7r5nafA0
	 lnjB5DZ0Sn2o7z7nO4h+KBX8RexJYyl2xuFfYM51Oo8u9yDdL0zIlGXidEXxGoWlUwgdL
	 QPWps4LFHglqovNy34HK8To+NYCpjkdHXxxXALDqgXeq5iRTSChCOwMpuSImZ2/SkJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/bEXSoA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B7D606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/bEXSoA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhtI2695734
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=; b=KGIO3bedx50d7QkW
	lOhct4MmET+yy0BxR9DFJ5vUG4a1LyjTMka48UxC56ddPOn+ktqXYYi7PvNZcvwl
	4o9uCQzuXU1pDDPb5vZ3ARnAQsYFbifgPTNLCbUOFgIFgQor4xnSkzrP4ccTSqLt
	5iuVjBNmCJKIuzMKmvFpfSaNbwPMEtlURiH6e3PhDYY+Yw1hSW8i1JodpsNmLIcN
	V5OFWfZRTkn18flBfjetBWUt6wFCmt77uslEEAG8kn0HNQ3RByeTmTS5U+WuIalT
	rjIHQv9nO4Mn6wTJznlCnhoebmWWrGltJ8qlVxBHWvxoWF0Kd175mu6Bzjzr21ec
	B55jKw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrt0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fd8fa45aeso99334885a.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 02:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848792; x=1798453592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=A/bEXSoARk/hgyTGyGtSbaW6jjLqt8jHbUBcfK7VN5qP0osW5GUTqm/0J+HfBOHzkZ
         sC+068ut3aEBV6UwuojHjsUBFBrqklWE7eY/kSaerX0lnGO9CPaai1pwY9pU0W/HCiF8
         HWxb/LUiDx018urgPBtePSZqs/moGIhsyb06mrzhuJ60SF/Fh9QfuAbt6jtZY9dbcEq+
         ZW1IDMhLxXMVvBlevpvdwKn5tYtjKTbCpLTnFZFwyonHrHNHQHRUfvV29WM5Y6r58Dyv
         WIMNIAWwavOHKIn6NYJ35QRFeBQWntS3NzarYKb1oWXx9LXMihePeRTyLvU7VtBlUkdb
         jffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848792; x=1798453592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=0h9pDjZDwDtMgssAGn1Rzq1nEC6O3R+8IadeR5ObJQLxBF41ftzkYD5+2fZ9Wsw+5m
         rq8KIk1FEj2GkR5gbkdaMDjebvzLDtXE66VRDRhfSbEdlHdtSeqYcdwCFss8vrwVX9xD
         UuqWJ63QMVNl0OUdVomVdOLpgVnpEa07JMtBWYHfFISjtmO6hv3NurVCAOTND30iKTQe
         sypnGeq+68RqT/l3xTk9qXyAuCuCNmG54J67ZPPJY1XF7WrquZrycc173CCeYA5YOM+g
         ZrkzoJdu9n1qdk5KIi7+UqjwlfPJ+DgCS+JfU4E9YRStG8PbSH3quGHz8zaCh+zdLWoM
         P+rQ==
X-Forwarded-Encrypted: i=1; AL+hErGvDuXrO3u7Uls8hEzs5AjGOaxa+40M6vvuGH61U2xbvMLyydatNHGduSzOtm2yAQrYAAAn5v9Pt/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn8y9aJo5wJxkMCPHkXGPzB9E2V3lm0N0r6SnCvx3afqa+iwlL
	mpQg9Mw7OvvYeeRTPcxyUyIotvgreZdofXgdpLhWZRoOmf9OiNhScXfpZ74+LLVxxUNTiAbNfkp
	AYX1KixVbV9MrOFryBgM34qWlivClYad3SG/c7mOImtWN+XTeFBGCAedG/jb/1dM=
X-Gm-Gg: AZFdTZfoxR618PvKgfsbhY/t4fsikTnQKK/5hh2IJb986d8PUb4rnEZac2zUewgiQdh
	t418VTodjIvYHBf3ixnqtjPL39cbG2Br4cEuW7gjvHNr2ZmphK0f9xXrhSI33tQL9GGMazDXHaf
	jj5CzYvbNVe5aUrs0K1MrmK09x7GLrP3kwWeE8ONCksWbGFYsMkfzgkdcrFUA3w0wdAr9fU5JTj
	gRMbEQCMVNj1Gx3EdTqkoAL8PuidAI2svygDPoY0+ABGtBJZBn2bSn6XMpopU92kly59LgJ4vZH
	dPV3H+RKLln4C97uge4yO1LubappKjkN3T3SlV3HwrezPqoDRuj83A3t3+Ywd9v7RXHsQxltVBI
	goabRwO4m7RyjHHa4xVfz+GPeollzXVqX3w2kSNIbszZ51ljkyK1eeCjKaZG1Wzs8BcxzYPSwOk
	xFPde0Zg==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6206321cf.5.1797848792262;
        Mon, 21 Dec 2026 02:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6205921cf.5.1797848791828;
        Mon, 21 Dec 2026 02:26:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:30 -0800 (PST)
Message-ID: <4fbdb567-d311-4518-9a3f-5190ef74b3a0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:27 +0100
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
Subject: Re: [PATCH v2 8/9] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xfwqMp4lsFYac30hAXyPaaIK2yE_Ks-M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX2wGdgvqZZlRY
 +OTPQGFB5rgGRY33y1d3E0bwShZnvcM184NvoQ7Q4cLxqmTIGKMmG2Uxm0o/opLGE6qNzqHY+Zr
 DQFK5BeECsn9+sGJ5kNvCwCyAK+wjAE=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28feda cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2ve781vBmJNEIDZuEWsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: xfwqMp4lsFYac30hAXyPaaIK2yE_Ks-M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX+SC0oGyOXkA/
 0KIkDIwhrX9GRf9V5D/dh4fq7jy8HXyhjs6F/Y3PZElCfaBL49N4UX8uiAlgF58/tbh5iNzhM2v
 l9luLdKJndBHYpo+kXf8r3ecq0MjY4b/spI+9DX4JCVYV9ritHf67gel5FcoiYSUByd2Qc6AEPO
 NyTHXzWk5+s7c+/7OxLRNKL7wMikzweu4+SkaRxxp98I2Y6OFq4rd9M8+ZSmlqCfjhKnPBXr2Ou
 6cNbNH0F5Ot79YxxWN3g6YHEJc7xM3uLDqfPda0+g9/A4P+WXi8qe9S4OMLjDUQ7gI0paKdPq7v
 lfBnC/SsRVR/TxtHN/2gwK9iIWXDTX3UtWBnC9CWCoY3QrGQ8zHHEDb1noxPMijUaFxEyWtI2Tc
 FdZIuABfdqwzEH8PptPfWfoYbc2hw6KP81ZyO5kG6KDMWsdrErRrB1QQkrZD6RWsMOevVqYIRje
 t6/1+lrGTeggN3I/jHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
