Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348562;
	b=SSlLZdiY3/40E1NyOzx0eamSvYyZ9QWOnQgGuwskd5ZH6WiGKANIVJsanXJczI/GgAxr
	 RYnxBLTVH0uZJdx6GLD6GhoKsZyckkVCJURbNaBbVM32xvR2ikTs1lZj9n/g6EpEH/D1p
	 UEbfVCkfRKULu0ZYjjodpw1PpNnpARCOJmCF40w0DG6CALHSudj2hH1EfeFZt27s4rkMj
	 Eo6p6ia2gDF5StMloWDn0Tji4XCbFAtRIwd9jKEVGivIGl4vjWYSd4VTbMxVs9KqvQAQ6
	 47/TtoYSWZBkDfZXVoMRVB0OGxB38ohQtv49C+BoK6o4WE1BuKvY6Bka3ziqVZFbkpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2rOyBLQCFH7VKhhO30KWj41MEMkMnBTkvmAOpkmiVTQ=;
	b=XufNcw67W0jTSS/rV7rbKRNAGJiy9Ce2HxUg8mKWCmV3rf3ZzSGKaJHajEobLd3jqUcO
	 sv1rIiH5Juz5nf9LE3uqXPgVgYluKKJ/vR65a6A/rA0JnTIIKEUx5rSlUtzlD98Dv+k4d
	 m1/d/1XLI8fCapiIa1LmQUMsScprXMmMYXkT0lu2AZCyl2soh2FT/wq/RYtVBGyBSbfoS
	 SFWQTRC4EWk8CurssAVRC2MnsC9zV6ItOHRduRL8+o9VLo0YtdDdrqBjETu66txYOj+w9
	 G0819VzwIJKmDLIZCkYHlSl5tI+6EU0ULP8qLzxgGMp0MicZWk1G3Q/EEon7mIbpurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hu1xv2oD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kg0SzZwy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8B3606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hu1xv2oD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kg0SzZwy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1phR469212
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2rOyBLQCFH7VKhhO30KWj4
	1MEMkMnBTkvmAOpkmiVTQ=; b=Hu1xv2oD7bCYYaOzxibY2zDE3BJmtnq0BY+bym
	r2TRDKKZsM9TdeNS6+r7g3Oa2rWWH50fRkcFMDVKwgM1+M1Y/cG/6sSF8ov51iA0
	wadzAZSUNfwKsFZd2dm6kzhdpI3pwgja2wiBQKTjkEymqmmDBm5s5hpkrWJNIaXI
	2tdEGLWMyUzRDNLyThqDlUYeDuKWy9OH9bNyW57SjXhRIKgQnYbl+X4s+0vga2Fa
	wasRfoCi9H5OumCUcKovwwjpe1m2M+IVIOoWiFM8G9CQ4HGQjkzhiXYyRf5O7M0t
	5GEaNPVpOLxDTbwF+cTbwQeVWB31nd2if3gPE0/Bi4fTSeZw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt43y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:29:20 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso517195241.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348560; x=1797953360; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2rOyBLQCFH7VKhhO30KWj41MEMkMnBTkvmAOpkmiVTQ=;
        b=Kg0SzZwyohyDlgLiAVCwpQBWcTxAktYkcbw1+u6WcD2NCH/V5gGJIPi6qJAS4/CyuG
         l8MekN1IuME6Z+AUu2UnZRi6sry0X3JXyPhaXnYzETmDlL6FAwIwn1YJWZVoikxFBct8
         L7p7HxQgnlbL0GHl2anhucEDnTBJVia/MUcZj4HJs9PIjgdKvPgKFJYc8i+KR6PywRQQ
         V/XXjg0E4EWgRTHMeohKSirf2PXnBNdiXemDVjjBwTRQ+emMN8aozO7kHgJ6rojhvT58
         aLaQ//xpCAPixbKXMgzfsbhfUM4dBKbfxK7iCGAq1VmaIXWBTvn8rIKNATdKgOuqS4Bb
         nRYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348560; x=1797953360;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2rOyBLQCFH7VKhhO30KWj41MEMkMnBTkvmAOpkmiVTQ=;
        b=SvM4NMhRuV2q1jWAp+6/FKv9CHjSU12NecghZBiYMmn/xL0RXk8VNCuvqHUwSVUKni
         Gcj565q7ajvxHnxDJbVScoluTUnbBgY8jBVHFZUTr9Wp7Us4F24vml4FTbbLEYW+VPM7
         la8PaQMcmgKxSLHveehrtphV5udOSQzRmx+y7AdSqAdhZXOut2vUF8A7qjur1UpjFG8U
         mdHbtVoIxlhj08JliYTHdabmRiL+IWKkcx6ImbfneVPyLvDk/fb/naTZVoLnz2wn5bcK
         +4B4Lt9KVuooHXF0JYXQnWfZZeD4sl4wzOGJSpfiEZ9gCiUDb+hJuvCW4icXYpdEy6KY
         2mXw==
X-Forwarded-Encrypted: i=1; AL+hErF3kdObTcO4fcYXSvNWuMxDYuoXnYYn/x7EfnVyFbeQLC4fLgsoMuuLehZh8qojrurzKcHiIBL3E7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkNNXH9mvjVa5bE2IajdkrsAuwExBEctK8jvuMzKfpsi4e2uSL
	J6Ck9yRiYA+Ek66QDhziW4sinTqClAmgSuFMxinBcco8ncNvNg0NHbcRHxGCFxyv6BF/bg5XuZ0
	mvYOmLeU+MtMBNflEjf+PPBlNKygm1RbXyp70vl3Wez1YDrFygykSDzWBpDkZ3YNngbOF2bM=
X-Gm-Gg: AZFdTZdGlyWQM/KEN+DCP6NAqX94mv20Vo8es9N1dWzzmA9wox0FDpE79aCGyuljUiI
	Eqi93CVtW7u2BaaHd+yYxrwPA474mMD1vyZc3DPO4YlDhEzIn4DuRbD8NjfKJIrkJJst+UxP3Xb
	/brqiBqYJcnEJEE0HbiEZOEkZlNS3j8wIIWwQ77c/opeLTW8PQwaTR7qg6C71N35RhPtqJ1/d1B
	td+CJPZzAiUjNG5WUukwDMH66KzhOTo9zWdrrTiLp6NgnMADN3X5Nqt5xVXrQrQaZBhFhyVdUmj
	SRQwhnDqHMh9EGM5BARLNoZDZg6vIIe644OLb/gegTnofFb8AjhXMBLI64J8i+UQv2ktKb1Qptd
	hd1T7x0VbN9O8wU6Zg+3Cc6/hWLjJ2rpRI2cc/SwjGCI8i5YDr75WoJclZNfCU5UJNw==
X-Received: by 2002:a05:6122:3a06:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1801eb6e9mr5121245e0c.1.1797348559855;
        Tue, 15 Dec 2026 07:29:19 -0800 (PST)
X-Received: by 2002:a05:6122:3a06:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1801eb6e9mr5121170e0c.1.1797348559124;
        Tue, 15 Dec 2026 07:29:19 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbc1sm4231833f8f.4.2026.12.15.07.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:29:18 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:29:13 +0200
Subject: [PATCH v3] clk: qcom: clk-alpha-pll: Fix the rate of Zonda PLLs
 with a negative alpha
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf8V07ZA+eBRX/odx0ZYCVaBAgaiEf
 7dgjBvDZpKT3DlnRk73Rjt0Osyo15NxxjYe2PGAVCmaQoPJPCOKaUwIpqCqO3TK1vCyTSbAmaL
 RGYiqLQUwxsNYEJ5xKpA3tL3OzWOzX64fdqO8aTWsynVRGjfY/rnlJ7LuviW2W5oIEGAkilLJJ
 E9ofrbOBd0oKv9QB/6gNTjRn5LiZF9JvTJJJZeKpyHGyR/lsixv29VOuDIBAAA=
X-Change-ID: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4108;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=LuNQC0LNrzCec/0C78MaejkyOWUZeIGsdHWYo2GobSw=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrIVzMY0wKuJNH8s88urY8/qXJm09A0R2Ouk+5Y
 bkp6GCFHmGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCayFczAAKCRAbX0TJAJUV
 VuQ0D/49w9ZsKt0LGqA+PYdNl4tpASdPPF+Vg5CJP7XqoLjGs1fKaJU5gIOEr8IJyWB4nElNXY9
 W/bHD7QAqd3d207s3geYe8+a5Inh5WLIVE4WZugby6ceK3xqIL1mfRQv31Qqmz6tKVDld9pko5k
 2rHbD+O/PoJVNbhbpU7rO4bnU+v3i0eUCjqVspMBJ6lBMfFGNLseVESFHJHba48iOajO6NmBPZ0
 h8M/cJDXwiy5spr4ItLz6fXhSsEdNmk07F94sPPWSKd/EAcxnnJ04ERnDlzb/a8MKKCGXlvlw9K
 esaDS+ubFzvtWQVzUhVxgbfHwxsk+Qnra2wJuYX4r/OS8KOupt09mQjq6iBxGmmc+SFh+DBkDLn
 aP+8XkGEUxbUXju/u1A9muSAzRcrPy7C6jXTKL+6FEQUvFNbjxv+BTmKLurFZECZpthd9ACpmhX
 QOY4JQTDUjnEWJRcPPDO72vycohIEns2WLMkPr+ApoQPBFgMUVFkw+p50T9NHF5lbVg6vR1Dc5b
 eokHVRPWkxu4y8PUa6/XvnRitMn+7LWPEFhCHGB77ZLUe/CqArcADip23wTtT0U3Z2x4u+be83P
 cuQTWkDEyjEm0LRGri+tkMZ+6+6i56Ih70hTrkNbj8jcCihJ92gusMH+elnSCT3U9TGdkxMb/rB
 TYA1iEZDS+hz5jg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: GIeOxIqCNmjuP1pn2Gzxi9mkCaRwl46W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX7wleXqn2JcF1
 3J+Ivd1AAVrTRUWZ9x5Sg0sS1fsVEMkeRRLu68dRpXCHm4hZteQKs7WBdUtbkyB4YuBL2iA5+HC
 IdVGGD1IwmzAtitnKO87IFmLbmLEOqQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215cd0 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8
 a=WdfybS8JCPomAdHwWQQA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX2B7pURuxFQYI
 ebc7hXYZybC6aGe5kvnyvXSzUd6Be9xUOMfTym22rJ8oK+N8EpO68Jg74eSDKO1iwSuct4EWzRJ
 ovFEYl2ktaTWDHJoNRDs57Gz8bjwgHqZ+FxQAvsTtJMETgtPcV3G/wgC0rLxnhXNe0lQjk5/gyH
 vFG1p4X6eeqKCOkaEL/LiPXNLmhCo7pHjtlX2NrCTx0g4rEvSIqYq9euGYHmN8Ksw3Q5LC61re6
 A54npB33H1VmoS0udqeQc28qe+PtgfShAtBt3mFq7yNJZtT3MfU1L4OVWmqWZkm9xYNtys6f33B
 wa6jEbmXi5KCy78YEaTY+c7y86ojC0juytNjrwM0LxGTMaG4JeUesGkr3W2x3DG3KiwWBkaWhl5
 lj1ZOt8kvOSHnNLZJqgS6HF5p4F5UTO3BWP+mE+YwhklEXrIJu/HGJtU/zxX8ovkNPxsNJCUg5p
 ie22IvcJfMF2gwd93NA==
X-Proofpoint-ORIG-GUID: GIeOxIqCNmjuP1pn2Gzxi9mkCaRwl46W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

The alpha value of the Zonda and Regera PLLs is a signed fraction.
clk_zonda_pll_set_rate() accounts for that by programming L one higher
whenever the alpha value has its MSB set, but both PLL types use
clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
For such a configuration, the rate reported to the clock framework, and
so to all the children of the PLL, is higher than the actual one by the
parent rate.

Add a recalc_rate operation for these PLLs that takes the sign of the
alpha value into account. Use the alpha width of the PLL to find the
sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
alpha value, which share the Zonda ops.

Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v3:
- Rebased on next-20261215.
- Dropped RFT as I was able to test in on ThinkPad X13s (sc8280xp) by
  force using camcc_pll2.
- Link to v2: https://lore.kernel.org/r/20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com

Changes in v2:
- Rebased on top of 17b4d47e826a ("clk: qcom: clk-alpha-pll: support a
  28-bit ALPHA_VAL width"), which dropped PLL_ALPHA_MSB. Test the sign
  bit with BIT(alpha_width - 1) instead, so that the 28-bit Zonda OLE
  PLLs are handled too.
- Mask the alpha value to the alpha width before using it.
- Mention Zonda OLE in the commit message.
- Link to v1: https://patch.msgid.link/20261103-clk-qcom-zonda-signed-alpha-v1-1-31559b3b872f@oss.qualcomm.com
---
 drivers/clk/qcom/clk-alpha-pll.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 7e8c19218a95..05d8afa4b2d7 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2290,6 +2290,34 @@ static void zonda_pll_adjust_l_val(unsigned long rate, unsigned long prate, u32
 	*l = quotient + (u32)(remainder * 2 >= prate);
 }
 
+static unsigned long
+clk_zonda_pll_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
+{
+	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
+	u32 l, frac, alpha_width = pll_alpha_width(pll);
+
+	if (regmap_read(pll->clkr.regmap, PLL_L_VAL(pll), &l))
+		return 0;
+
+	if (regmap_read(pll->clkr.regmap, PLL_ALPHA_VAL(pll), &frac))
+		return 0;
+
+	frac &= GENMASK(alpha_width - 1, 0);
+
+	/*
+	 * The alpha value is signed, so with its MSB set, it is a negative
+	 * fraction and L is one more than the integer part of the multiplier.
+	 * See zonda_pll_adjust_l_val().
+	 */
+	if (frac & BIT(alpha_width - 1)) {
+		if (!l)
+			return 0;
+		l--;
+	}
+
+	return alpha_pll_calc_rate(parent_rate, l, frac, alpha_width);
+}
+
 static int clk_zonda_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 				  unsigned long prate)
 {
@@ -2338,7 +2366,7 @@ const struct clk_ops clk_alpha_pll_zonda_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_trion_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };
@@ -3014,7 +3042,7 @@ const struct clk_ops clk_alpha_pll_regera_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_alpha_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a

Best regards,
-- 

Abel

