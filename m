Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508230;
	b=Iu1/AHEjW0pif1sMJ1CD3e5+ejuQvx/fUMB579FALz44/U6cnluWViqRF68+8mEMC3K8
	 htBprQALNejMhkYvpcWOjNoYa3y0TdiTbkaZeirzTu/dsdVXYZwtkcG/bCMc+3PZpPaMz
	 C03HcFTgBu/Kupi03jmsCw7+NjAU5wafhP1EYwgr7Fw3ORrvOaoMQTMq8ZEHmGS+LO4dV
	 1hNnr0y0S7wgnFlz14LJuKMXdtr1CPIteU3BZ0ms13/P3q3vfNgDtQE66LUPcb15oNYeL
	 IcfwcGSc8970JFdCzANICcvs51lxMFxVRVu7Ni1NCKFDOLPYc3qH6Rod+L9YngsjZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
	b=QQoj7kEpeKUT8GSE5+08EZUJp7Vab8wRLfQeiDMhDfUxUpcx67KQHNGNq5OZNAOiK/Hj
	 P979jxVzf8n8pTPu0MAkUp2v05p1UmE/kiJ1UArBuZg/iznlm24FjyCme+4USG57J0Fxp
	 bACyyAgvwBIL1IWLivSdR2HNnFuVZ5PvltIkt5+YT8PoMrFNugmgynswRv10dfGjNurTF
	 +odxvXtBASoxfbfqoJjE8x1h6Q2EK5Irm5QNVlsThH1e3AF4HvtVQgk5L7XwSWtqsxl//
	 mJDn+DTWsy2/CI7GPdAn+wluUB0JR6Egch3GEMZ7lfBX9O41A9LopZnNa08broVC72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7145606A330
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 22:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7145606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K60ZO2162709
	for <linux-clk@vger.kernel.org>; Sat, 5 Dec 2026 22:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=hvkh3Mm+r4RFcSOs
	7utJnZJggO+SV2kmooLJPJmS5EH1xlBWAw+tFilHNR2dUiQSbjaxgwN648u6Hsc2
	cpkBImTvJFWxgPdPVK5/gHwWR0JA5b3sbKsyLvwI7JT6Y7qJJivwOxLJVP2AFkzf
	hqJ4pinfgby+cA1Re0ZXVT2aNUlFAbHpp2k872e9wTzL6250XYFj/6pUSONZ1uoz
	DrouKqaodJH23uKdhe9ygy9tifPZ9xE80bUypS5okktehVZL0Nn/ZZ5CfSmvMjYH
	86u5bUUft30ctEzQxL7SOys79d6t8sKTI9dS5r04F3bdwKI13/qKq14B2Q+Piere
	30r6YQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs2803-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 22:03:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so61449726d6.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508228; x=1797113028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=LhQBRAPHnqlSdLvh7udFFmXVFcy3MbOeZTe3v/KCWWp5YFWjtzKt7fGCh/3ZGP1OZy
         ToA0pObPkTiEcA6JvMVEhK4FxXnc+4QmfAvYKDbD3Gs03ri/nak/pdM0BDYDId/vKjMR
         TmeWyl5plMKIhWfXkpXYOPGwNJ1i4ztqzgPwEI2BJi5AEt5pdGMgNL9XnTDcwLdSBv84
         sVZv4pNm9jufp2AjYXCUX1xYbmEupj8kuXSELpwFsJh5E15OWS+cwjXWVTAoWtm89kzz
         7TAVmgjl+/VOhIKRdCYCRi/VD9wgblABZTAyIJKKXGvfLrAjkvSfQ+kGbq2F5vCT1cn7
         Q4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508228; x=1797113028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=rEgOw+V7DfourRZ29Uh+3sOBH4VD+vfYyub6sExaVA7CnSNLjm0vMtWsXTecw+a5Ie
         cm3cCC2p5tnoVKVEI5B0quB4NHxJQyqTP/NAMoDq20h1GVg0VKJaNF6AueGXfvp8amPl
         rsFUWgAo17bD5COWaYu1mS8lVHBYRYaVC5aXzgZWKLJ8Z6Th2i6j56wT7RdEMM3aDDWN
         J6ij5GSuZJbwp70wXdLYdNcKTIAWi9jUzbNuWZL1QnRVQ8iE73gktSGoJMVeTrl5jehu
         EtQKIK0MA9CwWpGVR8t0qxGKxcpXMLStYV2j0c/q8AQsj4hcFQT6hS6Nu/6SkRvJZT6j
         FKtA==
X-Gm-Message-State: APuU4Z9E1UaTtSySuzTBbtUH8Hlg2J/djycfwpn/LDonKUa6KmJCnKHo
	XmOgnedyGndw+mrn0sfbMOUsxwYTajfYRiWnOUBvd+/USoWMidb5OiYZS2uDgplimKTTsSDmD1f
	onHe0eBorb+wZEK4zrm0x0jtxeXvquon89a27KWWrVprODbFJLhjJ2sKDAyAKETI=
X-Gm-Gg: AZFdTZe8YGLcY6LG0zd0BARYeNNogWrr6kJTAVT17eX/yRSxAHNMUvG55PrA0Fd0bVx
	mqDtWJuRjwkAzdC0TuukiUsmbClgnGwbJcv1/7QPYRwMdcbMixZENlfQf/h0MRT73n02E2/NxGR
	KsE2dPIXeokolw6+WLqpNH2OyIV++e58Hcqpi5XdV+eGnHlAUgtqhNOD13L3hpZNzSL9om6fK55
	UCaci6a0QRSyvIXP1dJiBChL6gAXvercaqacf952gb7XHzDVnNaJCT+4SUcHwMDpbPabiCt3TLl
	LYVBONlR0xqVPPpM1l0qLw8MQ465wwLB23PrU/oUdj4TciCTrCrn0uPATfBl+iuHJ18fgR/oFXR
	5H64zTbyLlPevABS6qjONo5125UJkFUqla/4g7UTTkMoHlEGrfhzVbJRhKBq5CHQuBI92/yT7M/
	k=
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952381885a.57.1796508227807;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952379085a.57.1796508227287;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm289977885e9.0.2026.12.05.14.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:46 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/3] clk: imx: imx8qxp-lpcg: Fix the clock-indices parsing
Date: Sun,  6 Dec 2026 00:03:27 +0200
Message-ID: <179650806957.1763228.5964750472600461124.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
References: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXxz4wZpfLdSiY
 nKSe0qDCjXkBYHvNzp7Xe6PrMU8xnC7id4c9OxvimLg/8TxlfaX1jxHWG8x461bP2iXNJ/UN8Po
 M3h/yNPjKPNHMGBUmoYp0sguYKy/UYVvd66WbmKn99WWgdNWhBvJBWICfS8krEdfNbEktIlb66S
 oakTwuS/bvaStfgWL82en3OtxCrxfYBkAiZD+Xvz4JlFxy60XDfbwury8UPzXbkeCsbn4MviWAq
 UcJz4rXUWBgHuiIXSyzXDo+Ccvxh0tjviUXriImoSKvFne/IgO7cVfWqduDgJjHomEgQKn08UpJ
 xdpdLajzpqeTgI8JyWzAYZW+y5AH5YsjG3C62S82ZLmi2wLqJdIr5vTjQH2PUv9bAJsBmeFTVqE
 Mf2FcEfrB4SXgAFePTO/uSZuX7+PDsINLqsNItWmh6RuR16n4WJdVCaV7e1F2/VYVLwrP8QCmEE
 wJalqF4UF/oj5Jb9Dig==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b148a44 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=tLMlQ72j2-ukZg8GgxgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX5CXJIItryuHe
 N25OZraRmJL1spjWWEUv+roc4mpnf41gy4EY4b2tIR8Q55QYrEPAukLS31NX3Zf9KayjY+/HuHK
 6LqyPf2P/bv117K/D/SLAC0x5/uGNcU=
X-Proofpoint-ORIG-GUID: 8IR6Ft9IpdbqlbmjEEGO9s5WYiJNT7Mg
X-Proofpoint-GUID: 8IR6Ft9IpdbqlbmjEEGO9s5WYiJNT7Mg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050087


On Mon, 02 Nov 2026 13:48:48 +0200, Abel Vesa wrote:
> imx_lpcg_parse_clks_from_dt() trusts the clock-indices property of the
> LPCG node. Duplicate entries leak a clock and make the error path
> unregister another one twice, and more entries than an LPCG has clock
> outputs overflow the on-stack arrays the property and the related
> clock names are read into. The first two patches reject both. The last
> one makes a failure to read the parent names return an error code
> instead of the number of clocks.
> 
> [...]

Applied, thanks!

[1/3] clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      commit: 1c13bef128b6644ab53e08e8b1d8fc5ae38d171d
[2/3] clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      commit: 0e8978abd53e82556af0ce52a9ab4df961afb0c8
[3/3] clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
      commit: 6eba3fd48a2e8e488063e43fcabe1ea84fe5a562

Best regards,
-- 

Abel

