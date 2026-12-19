Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653808;
	b=IkGiwOgfsawTmOW4LGlmr3zOKnv3IFVLv6QcubV+VMLkd0hz6Ggr3gYSHIzk6fLWNQaS
	 ruPvbPbN9HlRJS+h9vA406k9ABgGcaZXi2FLEhUucKKfeeLlJSfcmMZwf2H5RnUslVEYa
	 MhNrvivH6nfW5a1SY5JCXrSRzYYwy4GQ0EyxklLgV4ZgY1zy1Lr/LZ5TA0rAfQpD+sdbY
	 pne0079FBFi/gbVumHxUq+bTLVGzBuUVEeSMjf0Zx91wZiyPKyOFKxJ21y5QaK8yUxykp
	 KFWDz8eGGg7i2w9MLe1p5ctMlbLx5oVbA3xI6dyUp9Tm85YdyScZUo6AeFPi12jXlwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
	b=K4XfVYrBb/dxmoxKk91kcEBbnvavdP0w7fSreMMsnJRD7mBCFQUxtf95KHXQ/QyiNlog
	 2z756pdGw6zB5wr4IWda8z825VVjML5BFGgzodybHVKQ1MS00m1nBwBbXTmBx10r0FRJr
	 q6W2zcd7k4/Tw/arC2jReEp5J01M9trmWIbgyE7rkymbmZdk5OlYPIw5oydDcgoATssEo
	 cMJ6ddRPTGDS1iWQfV5UbtCtha0AIt7o18hi8Yb8AkM4JC43EsNZD+CSUJ73s4gHQ9J7/
	 +jGHL9rGn1v4l7/ycWONHQDIgkDpa2e64UXvkwi9l8Cq3gip7jGOTYwji8t6NvWhcoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA15606A32D
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA15606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l8dU443670
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bTVH9+VxbJRgbXw1UWMQ4d
	6jXRFq+ciTxcvZdrCAzfk=; b=PsOcLYErttaci82yWg66pYWj3NPxNKDC49UiLH
	LU3YyAw6+wxh6mApDCiwQs1iWV22AqXZXx5MIxf7vNXPdu5smth4dcwIeqPU1oEZ
	geFf+tRCAZz/Rb6dn9OLe2OFp6fzUeX1XJmczooY7DFZu160cMEsLgv6iqB4Pc1g
	OwRrZc+AuZkYDEuP6gJcZu40aNb75fmB+qUd8kbG15cUKPk9MwAxx40OQh8shkKO
	dNOYAjYGkYMJTzIn7/J/7wIACbuDm/DrqD16yPKsK5rOMjlqGriQQSNQw/LbJAH9
	5zmi84datS0JU3A4u5s98kiQoKuLrsyzgCNL4cGkLLDnvEng==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr6s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 04:16:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso912081eec.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653806; x=1798258606; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=RKx76BqxM3nRJ9rWBKZl8cCR2XDTkELeoTC8OVS/J49G9agCzfnQvZ1fYJPgIyzCqn
         P+S9AE+emP4VcypsPXWs6qZzfBD2EsaAm+3cBt93pmNWH+GykMr6bh8cWjM9wWRLRSwT
         +sNjU39W40J1wa/QXr7utUi9i4/xNLcZQaqhJVHwEek0x61KGz3Lc/cwG7//6afTeUNA
         wM11ttavVyQSw0ZEFzJ/qbSM3H0s8tFW1344cxn8/QcTgugVBw9+Ij9hlbjk3pASrrfD
         5mvHh+2ttg/73wDe1wnlkLRIveLsq3ucnH5c0DDhTwsUZkxnJArIJSWiCJzoXtdudefg
         g6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653806; x=1798258606;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=lBiLG89dqhTjQ9YQ8Gz/gx+Y6h6/mC25AykfBrszuUqd8Cr5ykKwhRZsIR6RJhpAqq
         2ogdiVXP384+2/o/GI5jBIpV17t9GCUqENGisq+Kp8WFzhmpnCbRyZp2OAzoNqmZCS72
         8KX5UVzD4TpSPs6FM73k+Mh8F6+Al5YASz1mk5k7Ds6D4zdCpa7Nj9Rf8iL90LvmRSO8
         xo1X0/fIt76U5mvd5+7up1Ox691RKUXDm3Jx8Sm79iuV0LFy4P/PvRM/7s2whNz39tQ6
         JplSi+inBV7nEZEiVHMiWDt7OMowgFb4QJKvHVjvYRthMrOvl8f5G5QoGNUJ7ap1Mrl0
         2ORg==
X-Forwarded-Encrypted: i=1; AL+hErEy4l5/dR+/3al8yfXatMHs1xEGRp6j8xWJ2gXfMsDM+QtydWF/xL6hBC+E41YCUftSBZsZ9QjTdfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOBilI+pG/Cu5niCsP1v/pfI0wgJFTJghSpBGlnbUVfivKfUSz
	16mPz5cQoowrcSzvCM2wTiYUCqULG5n0s/VEOPD948akv4Gl76pSplydvW4dgE1nIOSXfYtlrfe
	zkXEu9RQ90qUNIZA6W9f8vcU3jUquRMNaui9lPi0TwynfooAXuI1lrQAkPEld4h8=
X-Gm-Gg: AZFdTZfcyU3SJHs89b+xCyLts5sSXq4tipW4hRsi3w1WelAbjXBOmoXjlG9jk3YZ9Q9
	TplP/ApWd1QDhAoXBqNOcUjKH64t6EHb3idlUCA9zqlWgAkP6TdC+Xm333BM3arBOllLLfhOwc/
	x6HK816p3eaZ1nKsLR3pw+3yFF2S291SePUfKRWbInLKaIzNIdCtvr4VrS4bJXCxJzhWOkIkQJQ
	iMp0qD8E+Jab278uFag8MN+WBOcNiQJtDtrhAZP5mhCWl5eUkF9z4Ju7dr7d3hmuHS8G372M5nZ
	f05+D/E3Yo8fKB0TKtFH36eUOlKdZZtmLbL6nzXbLe3PfgStP9oGMNLUlKDj9tQF9hwhCtUHR7J
	cKJ0/jQjcV7xB/LvNs88m3U4FWj3BFRo7OMgWh+K+SwHiOmKC+vt1UHkiWhve6PRralk9qgshq9
	aZZy7sYl6bmQMsKtJDHJ7Al5PAKcQBgxKKTBITPDjCn2hqHbKn/IIsF6jRMdL0MJj9IT4e8MQ4J
	jERxqYhKzG9YsLPgA==
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578974eec.16.1797653805815;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578912eec.16.1797653805181;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:44 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Sat, 19 Dec 2026 09:46:32 +0530
Message-Id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAFJmsC/22PQQ6CMBBFr0K6tqZTaQVW3sO4oGXQSZRCiw2Ge
 HdLTVy5meRP5r38WVlATxhYU6zMY6RAbkjhsCuYvbXDFTl1KTMppAYBB07W8lJB3ZtKa111LF2
 OHntasuV8SflGYXb+laURtm3mhYIy8zROSoLgEbjgRomj6HqDpRYnF8J+erZ36x6PfRps00X5U
 /wqRJlQqLWRUKNUFv6g7281j9Mz/TV/+zHTBuTbEc1NMeAy8yyWUCXi/QFJOwVpEQEAAA==
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: wOw5RGY9bWP3vi_EEjm5HYEp0nZZ1oiZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX0D60mzDgSJ98
 JPDHn71lKj85Ig5ZZhMdeXWCVn+Rpq83gxMbRGb51qPBd++plXLlueT+YSlF/kat8BOK/6Hv4O5
 VKiBW+rwaRXHRUmIWeb5wYLH2hrPZfg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX+s1gff4UMY5C
 M+9r2Hc5VHc86i88/qLpIEZ1jBqwpwXKGPCOCI1wk1ZuvyZ/0nbQxev8+3kp0Z1zi1gZhhZTblS
 lkx7+dQYwAbf/Hz1Xi+ntVIjXM5OLHFNo89uyOuyhyiyr++TC4SLqghmKSVPZiuoMDsYep7o7Ir
 BJVUcoCBPsLEik2fmsjf7LmIoVK+EYWbmTok6aGwWCl1iwoXSszcGUtZGFCbp7OcykVWaGOY21l
 vBaFHSml4tpFkWtYxzDXtaroRI6N3QsXuGlHTyeGtA+4mASHBxl/vbTH4+tGLh6zci3XYNUEh6Y
 hiyuAFGHunBMV9Roh4uRB2OgKVXYuNqojVEQtTJiTSyDX3DK2SszEAYkVuXqCkx0Y0mYOM9yoXe
 Dx21NQQQ8qzD05sVKHjSvt6jGuJ7+B/a6bJWIKfj0vrUbPzqP7SQiejyXnc0rWj89yNby2cjQMX
 NeH/a/5MSOBucFl1aHA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26052e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: wOw5RGY9bWP3vi_EEjm5HYEp0nZZ1oiZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

