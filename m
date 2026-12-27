Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361213;
	b=FHgQ/KCpUIpc9FVe71vj/A7GopkSuFENQCMzzm1GD09YWorvPaCpLupLl27hjzGiCS1m
	 nMHKnq3FzmYQfZ+zinV5LxZxk3wkM7QwpAkNKhHOWNc2ftRIsxsU4FjMvgVGOv1yGB2Y8
	 fc97fBtdjSHKgdlJtVe/uVbFjgl7GbstswD3Q3Lf2VmVYtA359p57PfqgaII75tcGs0XO
	 8OIEdXLoJl0u9kL8e7BQDHkyuEdCWxerrR9eKB1/+fo9G7FaosIutvyQw4LTG1WV5leJ/
	 zNX+NUDmtmV1KrkghwLwEmu0gPkwQgXR+oO2nw/x3g+yynrfaGVswknBeZcw8C6YY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
	b=Xhgqlc924aF5qq6fSSbXw5rZIDa5GlHwe+M99g6K2cqgFFW11FLednQN+p7aRSuxYVdn
	 uU22rhO1kKaSsaWs0Gl37JK6GaIt2UxxMZNv98bNCs6/vpnib55R0eXg8C27woAKJKTtW
	 Iap6u9K1cgIqosOcmjv+UFmKMscrLj1Kz0MlKuNlQIoeW1zvDVckCiIRfxWoY02btJNvO
	 Fl1WhGrZ3jOWyAVX3NhmmaUUW4v3uasHKQMECMwlYguLADzdjFYdzlYE0YPcR+MI928xl
	 mAoRmlpRJ2somnKBBAgn0WBCoZqoOrEBQ3Ulri34am+ai5aiCnB7IGhMP1jtJT/iq+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E9D606A31F
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vRTn722367
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=; b=enmRjpOnplOrCu2P
	bs7PeR842qocWo3fGyKWn+GF0qmC40SwPfS8Uw9nuAbhxF9cB1inaEsk7ADjo5nc
	gleXcE/o7UE7P0r8JNt/QZNDJFVm8SY1stElcIOmIPqxKGGN6MfUmB8Ql0CZDu+g
	e55hYbCaEsurVCyK1K1+fipwFuVS2eFHdSFRHKspXoA2Kiy94KGwAL3kvf5NnFCV
	7tfHhsJvQsrbNTlKX+wF8WFfz2xaytN4fwI/UsjIb+/KFD/3pB6ZO0uH5092opwG
	UrkG2Dd3QzByPjNHRzPNnWLyHyHDqp0EsZzJx6yUnXMd/HovyOLWGTHLim/sUN07
	7LUMtg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh28h1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531f865af0so837887885a.2
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361211; x=1798966011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=CoYH3WhtQDeRbEhOXX82V6vNgTOcxyYtjMhCNpgsTelYcZC6G2YutiIRc3JRnmVJ0p
         BdqwnyXuHPg7XrS2VyrqryesF6RG8gL76vvvOvG1gFtO6GzUnpEzaaI3GG3H0rcRiKYU
         m418qP6aOlijsq5vhnl6LpbfMWjoRujie0W/mq38qa+w23Ysz9PvSJ7NJJpN8vZGG+yb
         IJjknbUpGfZWjvLx5o6knEPQ72Lo4AOlGL530gA0x/SRkYcqvEjWVyVLZ75Hw9hnI7zx
         NH90k5lrzo2FXrmOehnxm+7Pwwt1AdlTo+v4zGBWeFKfb9oIHhqAwqKbvgDwKTG+5gHR
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361211; x=1798966011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=yUvM2xy85VpyxZPOpI0y25GeztSf/X/1GWjdzglJYIQ3+XxPj9L6EbEweP7lfNFHJK
         iPbOIhDuy8VLoo8ZDERNaSmbDfffESpnSxVSic6E4Cow3R99R+460jaqYOZgm+vPgB68
         Q7NBsuZnOKSBduFFmcx0LK32H7RltaqlLStl6UpjmMItjS3mV7V9j/UH1Jb8cniM+Za/
         jMYmdCju+1E5hsCqSI/LscSgwXtDM+Vw58Zv3o+RrTrsHtI3VysI6dgcgGCG6wbzBX8w
         /BXCvl28qp3BwEWkiStxHNzKKV2Qc8RVttII+XsmURlxDr3VrSb39HkN3XCYuXnqE8Hk
         +AYg==
X-Forwarded-Encrypted: i=1; AL+hErEij6cN29iPUayG/kPP6P9ybGFJmgEllK61yzXeW7o6pstl5ipIlS+mSBYXVkU3X9q2B4v3lCP43R4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlPKaD3CSsoRnWn6H4yksBs+MUbCSMFxZ6sC/Vao4e12YACCdm
	leSbZFNAP2I0cmo7ai8I/jIyZxc7x82FP49yt6dbd1legVgqEbn1MpOyuAtrHy3e+Zlgl6AM8y5
	2c3kQ1nCup9vXlcCoVOiakTdhIZC3HxywkaDHw+V1eTD1cAp9w9c82i2jVUtuDeE=
X-Gm-Gg: AZFdTZeVgXL/HkE3F7xnugD38caSIVdzqp97EG5yldE8P0/9lRTIsrhjIub5Yp73Aeb
	e1a2bKiENCj/EI2/vAmeNLxiITRocOIDPmL/TSzaXdbYA+zFhQeWefcAR8jTnrWmyYqt/7Yt+Tn
	ZNCwVFpqYmm+fT3K8MKTGqvT5J7bTkWmzIGvXuddb3Js4jjujqSr3VPRs47P9U5LCW2RCxsxUfz
	X3YDRfD23DjJFHWiAk5Wogv05u7ip0w9MwLG8qmmxKqlZ9cSrJXf2Wd3YIUhTBMXWNtUP1gMMa7
	aXdR+FgBYu6uXH84b/j0XSDUI02bssVmmJ/eu3mF+dE9be3C+ZIbHHYCfsO76Zsrm0lpJYxYDjV
	4W4hVR7tYMclVslOeusZ2dIOdP0mmpXU3zWr7CB5d+3g/p3cpQ+WxV4dAI8dxZ0tq0pux66vK6F
	PO4AXANWt3GIqkF6AIBCwxNFqq94AJyPDep7TLhg343b6PBo0iT48GRSU4iT0bEbA8olA8Qtms
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011561285a.10.1798361211138;
        Sun, 27 Dec 2026 00:46:51 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011559585a.10.1798361210646;
        Sun, 27 Dec 2026 00:46:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:31 +0200
Subject: [PATCH 1/5] clk: qcom: branch: Increase the halt check timeout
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
Message-Id: <20261227-sdm845-imu-clk-v1-1-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wy80D1jvUd0fBNBE13lO2p5+Sihs1I3BVB9ldWILTUs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBr+Pqwx8tCSWDpwVduMpp/6tfASTPgB5fJE
 n8qSb+InoCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQawAKCRCLPIo+Aiko
 1SdAB/0ebKEDhfgbnOy4a7RjF6VP+2+JTEGa609cHk3/3qtebKUGW4QMK9gRCUgZNLaZjWGTAgo
 iqQ/YmvorgzzDW+pRoK7qACEAejwoJhQ5i7O7nfgwcOV5VnC7ZLIivkgWWm+C0fM4BwcVcRRHgg
 zwydQlL9jHBddFIEqxKWtE7Instwoe9PUJuc+FNgd4j1JD3OoKEcbFVxG4V7GXWPfPbk/7XgjcT
 FF6wZYgu0i4DGV63K1zUFcFN78T8XRltPeV/o22zJs/N/4bNQUb9dtcFLBPrV18ecPYKEE3c8t2
 tXOx48iYcvXXtFVvrKhngCz86mIYITlcySBN0aDjpITSZy+p
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX9aF+c+/1SWrJ
 ErCgY6vm+fzFIjpwh1nedCsjCERVzFg92aVu+p/pgsSelAKjJz7KlK6ftJx5v35jwSdpQFivd8Q
 b+4cJvZ5IWymKdHT4uCyBpWGh5n7YDgp2b+NDPAh6Yy7yXa0DFTY1fwtS+xM4fdoqDQr9qS7bxb
 GtOdf0KnTzR4efxFANa1mYgiEccPBnla9dLlYMIEx/wnDfBTEpBrcmsn9ga3jyn/7iHirJPeHPJ
 A3dbYs9+gCPWdC1eCeUKe5mFR5TuPt5t5WxX9CO2IsxlIjPTmwb/mTDd1RnvnfxJwiRBnGAGDKN
 QNl/xebnJZEhhl6JqXSkQ1XZP9Ll0XLwI1f+gflgTCTpAQX3gXR/p2HyNNtaqw4k2Wex65kCkON
 QD37hfxP6JbpKPLhQFTNfgH19V/otkP2fdCVDmO6GasciWNshI0dE+HDwm+npRjkcvIMiSDzF9O
 7BD2zpv/n7pWmbQI7CA==
X-Proofpoint-ORIG-GUID: ylrBIi8OSRK7oT3IiFX395V04agFgvl-
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30d07b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=heN_JOt2asBP3dJDPmQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX6vv80PCc+vBi
 O+gnIs7oxmMKtX1Cds/w0/KsOa4uJ5CDCpi1nfxIBGmPgrxH7tpz+OeaE5lwn9JHT59o49f7oM7
 rAcJootfGP3slioHkV1HohZHYM1LKvU=
X-Proofpoint-GUID: ylrBIi8OSRK7oT3IiFX395V04agFgvl-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

Enabling a branch fed from a slow clock can time out. GCC_GP1_CLK
running from the 32 kHz sleep clock on SDM845 takes up to ~210 us to
report being on, while clk_branch_wait() gives up after 200 us.

Increase the timeout to 500 us. The downstream msm-3.4 kernel made the
same change in commit 20ca9d193bec ("msm: clock-local2: Increase branch
and rcg timeouts"), noting that the switching time depends on the clock
frequencies.

Fixes: 6e0ad1b6c1c9 ("clk: qcom: Add support for branches/gate clocks")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-branch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
index 444e7d8648d4..acca7a3be835 100644
--- a/drivers/clk/qcom/clk-branch.c
+++ b/drivers/clk/qcom/clk-branch.c
@@ -77,7 +77,7 @@ static int clk_branch_wait(const struct clk_branch *br, bool enabling,
 	} else if (br->halt_check == BRANCH_HALT_ENABLE ||
 		   br->halt_check == BRANCH_HALT ||
 		   (enabling && voted)) {
-		int count = 200;
+		int count = 500;
 
 		while (count-- > 0) {
 			if (check_halt(br, enabling))

-- 
2.47.3

