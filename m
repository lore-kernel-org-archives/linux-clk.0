Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835550;
	b=fiwMT9HBmq+so83UtV+AH00KKRFCDxMmBXQ5kBR/6cvoPmw2Q+S5N+G9+Twc6z/ENDE+
	 80xtbNBYascLsTWyB42gB3clS4+KG0JiMRHrw+jt7/zMKsdxnj9oZiCp6D8beMP0n0I2Z
	 AyWilxE/PAunjXwaid3iqjyGXwblQD2TFZa01C1AndcShd+ZRCerJ3RagXUcSgrNuo3GM
	 WQZiMKrrbDVvtoAjCYODYPQLJH2T191sc90U/X2EGgcW01qIjwk5pgyjYZ5t+LkY3dJ1X
	 W5pIc8Dkmq5TngkjRFMMpUgQDwAvTAfAVAH5/+xkbE6Qg6bqH2+xsk8kSlS+JY+63aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
	b=kLNsj6mc+F3+694JVF9foKFnOTo7XXuUFFjHlLGUS6FGtgO+9tclGWZd7ykMzftTla62
	 g5HsrXZgY9+/Am6aS+d396uOd918+gPuZFtU34p1zKjdDobKlcn49FG/dsHKtYadSp+Vl
	 xdHv3RLdJUk0OrmKk1OB52nMAG5aHstGN/ma5GcJOt0LJ5fDALnllk1dwyJmVUetI6wYK
	 foNVURgkRsXMCtlnBRljIzCallGBNq71DCyrLCECiSKNdcNqvFNNlJ7lSDc40x+ezsrt6
	 PxoPmVNbXUby5YmL33+fLemZbiYBy4wiL5dqeoxsz+jpBl6MCsyJtL2A5p5sYrZ+kVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC88606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC88606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL626Sa3319064
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=; b=ZQBvmWR8wosB/axV
	Y8AvwmZsdcIJADtZzT7B4bwL4gjrCtz52mSHgM8YKzUXc5fzYkG60feEghugcDRB
	tOOsFebmmzbqjMsGEPfJmv26OxxRmNxU06uuBuTGqACaZvVOm2s17Un6dPhdhZ2k
	aPsPBm4CtAGP0e/99N/D/RqI0vayxKdMJg/r6BA7EDsbcamBs/5aGA7QU6WiGl5K
	iIrLuc25r6+ZxrSqR5SuSAA4SY428jOst9cQsp2sZlC4+bYC9p1hdJiqi/qnUm3i
	DSnZeavD0NyCTOfKFa8M4j1X/EZdyHl7OS0Dn+ZGroomJ7nMgPnIMZ3jez/JZ3+4
	xZ4RMw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r4fw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso1634519c88.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835548; x=1798440348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=i0KuxJbxFMv1obAJsfPpp++yrWwboHHyoWTRmHQP6rcKtNoonVEY+80SgOedcgyY/g
         Xz6D+uxfAjAxYTpFQ+T0Dmfw/lFyq6PdNV5IUMmKYe9en1+Zr29b/Cs4oKv1+CCLPURz
         r+VhsN3l4kKHUX6wlCfHb37cDqOuguonq4spwjSpifDgtT6u0mWlNylQbE62PQBqtGB0
         8OUaGGtnyKymhi1MBXcyi5Q0wHt/zYcz7B97Fb/1tlF7qxAzIpSHI81sstZqcIH/11Wp
         rDmkyxuefpmp/T+IFiZJ6tRwNU8IeCfmhSjmWqmVteMyAvXFC9V1+OxcI1Nb8quiBxpu
         wduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835548; x=1798440348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=eAZ0YYAdR5sqdVd8PlMeSMt4M3UAnyLrQqzzS2FYD3A4y3YOdfz2Ug9VG+a6agwYrK
         0u8uQ9lrX2bIv/b8Aboam32AJM/s9u4NL71TInEExM06gciwGcgZbibnvd/wXPQA+8QW
         lNhsFp/G6mp5wNsx2y/L/WfBy52Wc0t9o04TPsl5dFpSPP47FhqYjCNoVvy2j1UFhspW
         leW0FxL3/3WSo4mDmzkFmm3gg7LLgNO0P+MYtKXJ5EBFCOK4nig8dbiIwRA/7B7sHD9H
         WCSWPloom/lGPl91coPEzqWXvPjzPw32ywClbsManbsh9Kk17Ie5EMOCHFUpQt3nDt+w
         7CrQ==
X-Forwarded-Encrypted: i=1; AL+hErGN3Lki7TCQWUZX/+G6RzYwGo3oCkTXHmsJAo9i4T7Y8QW6YGoHYC407WfTpSCoXd/OxkFQRq6SbfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7xbn6HfiBGwMcFod3SAVosBXGKUNM95z88dl3SWgp/qFwZDhy
	EKDcpOv+88pyL/IPCmNV4upJIDdjxdEiawwFlbJVnolRJi+Y13d3N8V3rLcubW25uQPhhstn+dY
	CUqMYyyxw6nwM1mC+IWGt9ELyetIMFBesH9h69WeVT2Pmra8ZtTLk0cw5YUvkBtU=
X-Gm-Gg: AZFdTZf4zBrGhCecnfuCLvc1NEP/QwoU/8DnEQIZ0i8bqm7NNTYZHyGnrci7bVpotn8
	i5Scz+BnSsG+UWZlUjDLCKyeEMZPDNv5flfGWhiGjkp4dxAniK7/Z6ZHYc6tI2AbO1Z21zM1NGY
	Ec/hPmK16DhRN0MvnUu/YcYFjbsuAt7ZgW01uPrcRlQx3lxZW9ylmCBUTs0ihV9RNplcR3wW76W
	jvZMsaydqAL6LVH3g4jUOu7TKgK6tIr+E455Z1cucm1gWESrPZgNAhoNy6vSVrOs8I9SUCVa/04
	PtkdBhdBQKa4ME9rNEVjngc4XBrsW16AbLkMGVJO+Nj8xTHGUSKgGufJn+cB79QAcRpDfBOgukR
	VvhtYwru3N69d7JoirVx/tOqQ/ROaHJn5W8G985K9JIM+V0H+O3aJ7Rg+SjyJDFV6wI9kgq7+uk
	qGmXr4VbpMsJfyXPsrAXNORMkkr95GCs1FgDs3IECFSOqYwLgbXxqNrh7VUfbcysj0K4jxBU7gt
	KuPMondKRaoG7Z4HA==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800645eec.3.1797835547805;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800636eec.3.1797835547383;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261221-icc-v4-1-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxburQT2FyvpU
 4ARiZZ3frq8+/yD7s73WUDvNRc7XmEzLF5V6iot9UB33GD0JBmEDzpLBw8lIwO3RwqhkrX4sWuE
 trXCnueTt3qIdwxSpm4WHBXN2hn3HFM=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28cb1c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: LQPGNAKbkTPsgzxOwKD6hAYCMXWs-EW4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXzByAVI6bsZZq
 5ZRielZT4xQJffw0fIJq7/1yU8cWCBlLtuPXqQ23dWwY9N76PdoPMmEPBg62M3w+mG2DJDw6jNY
 REeLeqWIeY2FzFCpbBETx3lCwr2rcCwnX22RprDQBL20uvXMUFbRtLRIINNXQhp150dUtInJUEl
 MjfzU3khp0JZGQByBuNv5CLl8zUVFMUmPAmwQEFb53HkSD2U2MCa9ODZzbfaCCjyaU9QnshYoFN
 1gTFQ2mRlZ7WrgSW3nm9ch05VMXXxGw74JoHsXShOMUvu26DK4oxpC/gOO2YDFnCWJEkoOc4AZJ
 fqy/5M8y4ONw2zQ0Pmmvpc50IsDaDOKzA/2UoP/hMc2yf/e+delUHM5p2dMkGirF3UGqfUZAMRH
 EIXd7KM4cu8GxWbR9ZGR+TZ1r5EOps8mwoNjFlUzLxMsZJU/jkuIJrjUVrMV40bWVTnNRtgtZ9p
 a5GuZyGkmW9zvaMZJYQ==
X-Proofpoint-GUID: LQPGNAKbkTPsgzxOwKD6hAYCMXWs-EW4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

