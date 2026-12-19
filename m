Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678852;
	b=1jwkxcwVqR3VeNL57XQqMJY9HYA7zUp86Mgge5ce7nSZFwA/jbLHLtq7GKus1CQM+Ilw
	 jHsPALTlBt6fQSkYZOXMm+nS4rdtNFEdNkM34lHa7w12yyX/H+2/vkuNCaYjc6Ha1d/Uf
	 6TmIog2JJGhvyxbj8IXEUu3Smk1mG8wz85hFqbbsyhlX2zJisDeMvlI9KbDuZ48LLrL0k
	 33LOJgURRq1RXn0jLREFfy3gOTuIu6YYB+3Z+eJbAnIWboi+WfqVvvBoZvgAUO1pX/KD8
	 B3g2UT++m1rjjrqWlUCKDYhXWXeZbI/GavXjrnrbq+zrz0+1rtofuaNj7/ecBI5YTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678852;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
	b=3kFdbhuL7z+Xg89d6WluI0xxfWP9hBV+85nmSERWoAp7dYfA5KsKuagq91CuXLP/CqUN
	 Bs0ksowlr6KRSAs+goRKqpzEshrOrVCrlxKpT7lO16635ReyjTbRSM04sIJhFovXLXpmN
	 0hFEvPyHBcrjnyZ+QNRqBCt7LEKQFa7Te7GcxvO/ByqalcOw0tOZftjSFwASkBT6bCw3e
	 vJYe1PoJyLWRYTBGYe1NdOgr3OhS4+LOWNWYPj1NvmIdn5h4KXEn76r7LJ44gtE8siB8o
	 9hmI+sK/EdM0F8R//YRi6Ernyg43J3qJu/KdrwOnNLqnNCwQDs/J8Tt74DT5SFI4yDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQYf8NuZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bd4sMhrH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B053A606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B053A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQYf8NuZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bd4sMhrH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uXi2805972
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=; b=MQYf8NuZZb7fX/s7
	WThlIrb5zByK0aoS9kStMw9u36uZEiQ2q+ffzPepnWiu4ITnUh/5Ck6sJ5S6p8ey
	CyTGLi3BGGhalr9/2Q4vhVQGoXMC7Axhepih615BP0I/7xU8utaKe5Mn9PRyK9Kr
	WXIQ1m9AKlXsTqVXzxLIVzekm03qqOTqzfWoHhxJAjVk5aFYCOkuhWq9FhiCElAW
	t8HF1VtfZ+R1saPPBTX9OevMfg0yMNGY5oBvUT33OTac8Q7F0zS8y5Rk9dPbbX3e
	LEVOWBBCjmtY74mMweUefGvZafaNSdT0VGer4SbdbiJlJguJ8aVbjGyE4oZ7Ml4o
	pUV1CQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:14:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so681601485a.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678850; x=1798283650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
        b=Bd4sMhrHct4ZB0f/VzSdFJRdNnBto2tBsYYmpus8IOpghtJdtwjGsO9Fdvyre7Eucs
         jSwOoWs2n+GkvEAYBST7pTmO7z5zrsGEFlxEAg0hlX1jEWxmr5eepxvaUegmS578iO8l
         SoW1f7Vk67g3GMYWf/1IGusD/GFfmTU7vHZEVbobMO7eCBtWJAQQb/rVd6GDej/SgsbY
         gHyJzljkBwS1BCL3N2afbMGs3BoSeb7udWS/UgBcWoRV+iaZyYzizYSjPiytdC+xyOIS
         pPAn3oc57soA54gZbrsjWe68XbUGugVG1KtC4pBaekbflkUAQzg5tugzyhGXbZM8Q8vt
         Ut4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678850; x=1798283650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
        b=ftvqwje9u/ucgFJnnwciy1XwluqjiGmPwJ1uM8OT2n9SH8ZnLKEQPLzOZXniPypX6o
         JT1dq5aeUZlP+dv2AF/ftsHqOxXyeM7/ZEulY7UEjKivlvf17KqIYPM/568/SIoxityJ
         9sZgkbMU1WVWDSWKZGGjS/vw7gCMKt9PBqezB+dHPSLMs1W6Cjv/NnKTaT1QskVdJJAy
         dbTUwtRnyJlg7rm8G2DOVKCCyLSEvHvqG+46YEYrh7bEbPwfHlBF7j82xhZMto5STAI8
         uc2/eSXQoZGcMHTJv7xiI/niUixOreXkUNMgcssr+eSOdWdg6+N1B1aEfCYMJp9r9nsT
         lHDw==
X-Forwarded-Encrypted: i=1; AL+hErEdRIeJJLSaMRa594c32M3d/I9z7XgcuqGC4haFV4gGVICDmuLMxnaEEr/wENHDjVxSPqQhyGocM6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwPtEXqmzbKXjhYFtoIjTEKrlqnPEL7+MZUb7KW2rkxspvEsMn
	GBPpl2DufWJXWoFZn4Y9pzzd/HFGFi+JERrc8o6WVvzZOwZwXQQWSfmis6iGaUzBkB0Ks29ghPK
	MMZudp7NKWfOWPE0tr+OQMqye92zRzOuydMxztHSl0NBpco2AALi+s9frXGH7vTA=
X-Gm-Gg: AZFdTZczVkZfMBxiIvAg7dTaI0ut+IHf9DaqgGokFvCUbMLU7F7exNkb2xiC3XTxNAQ
	U4YCK+d5UOk4W2AwJT/5cuoMdFSh4N7oTH/5qV+OQDDfX70DR2wIrSn0kqQrMUTgZLLecAmH+o5
	v/0Ac8i3zkariJwLZqlXp3QIGOcAD13OOP+P5gkv3OWk9afXU1C68UdcIr0j4EsuQTvVD0TDgFW
	B9AOT6GzNGNGZI5zJqyGnKS1ki5Y6jf0zN3u40iV/PGIqEQ3JtXqI0F7e9Ed452RXhd7nVo6wAZ
	aqw0l2vySqSQUOz2V2fw7m0ZARn4bkQq3fQsRdhMgGh3Uu5fCTL6Qx1OSX0LyXiaD3y05BWSxB1
	7c/8zWJJ6oVzTxBBlhI8hCEwGNXW0til16r4oRgm2RI7q/lr+73W+zBl/UDLwxENx7p7Kc+eYGq
	mTfff5x+1VgQs0ZkTiwvgv3rEsRZouwog3rK6/xkoOQFYJFsEGAgmEEL8lHZTT9j2DoEz2E0Ex
X-Received: by 2002:a05:620a:4002:b0:93f:dea:3b7e with SMTP id af79cd13be357-9520aaeb457mr142196685a.24.1797678850052;
        Sat, 19 Dec 2026 03:14:10 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:dea:3b7e with SMTP id af79cd13be357-9520aaeb457mr142193985a.24.1797678849599;
        Sat, 19 Dec 2026 03:14:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:57 +0200
Subject: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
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
Message-Id: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BHli3gV2BYg6fuSfAN9ZnQi6/DtLbcjHrZrth73omm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb2EToLQOHBog+LjDF4vUzfUGHXSkogked7G
 WuuTHcjX/qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9gAKCRCLPIo+Aiko
 1df9CACPO4iRFd8xH3sL9qyN06J/Y8B6i8EzeOWdTI3GNv2sVpDDjh6FjoZ+om6WcGKh+P9fuKS
 cUvK/Jfb+2kwcaAF8nHm6A8syxtT96dFZpJhmaPvcs0CU4uDosZH3Xsm4k0q+RaStBegg0Qyhbn
 KbFlhCU+fGMG6RgxjLwtTmnT2Kstq+W1vk1Mng1BPPiR4EbIq4jul1YwKPJQo3CW7SY+KCFPv4O
 1edney7oRjLowdu60gz0RiyfvYkOODP4aLNpnRciJUhLr63q02//vAGSvR1uXqziwomBG4nbUAP
 VilMjSG2gFEoWX+s5dgzAS7QYg8zuULuWIh1oboGJ8I6aIrH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzIClD4eijM/H
 shseaBgzCRHEsqW4NxIXA/jAkbFsWXK057t/WL8wpy7mGvzBXuPEfoiDG/n7NxeIxmdQAOPC/RB
 nmFOWiC05vzTcNUEUiOHdZobCkwF0haipGrRLnlNVUbnb9HIoqYJcRg7PBovXQMKEJ5LCZwO0QI
 EfY6pEk0A+C3DLnd+ud2qVN9cFRkSykMSIaGdoHOkVvYyaVHEqFzjN+lBV8NbJCS237zwKgQidP
 rmJu1mWisCrZAusV5Vd2TnJprchWaNaQ/yBIxdmZQCRpPqWSxKRHOhOwvRMtdwQRZkEy8IskubB
 FDzq2NWOKpkpezUQDyTOQVwDcq9uLelYmFFuF5YIQNlSGvfRk8jyZvk4JsHLkw3b3PK8RzkWYrb
 ABLjdmKfcslS9Ka/X0M29IIX2P6fCeaF9yeu8OUjSUoj2gJHzQ8fDWiHNG4tGry7LaZYVgzX6QM
 l39BQhV5Z+Hy+VD9mTA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b266702 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SgI9Mf51cyG_VQ7WTz0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: zWo2Oqp1A-H-7KdOO3Yug-mbotG1yUxn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+NUpxT+G6LsJ
 TcoAr3JyxOl4IJbB7UKAdnStem8ad2MIl97XSsFiPQNTgOMDHAyLNjt4fKJ71eJA5JvdJM0X7hW
 nhP/OwQZ8iqH3/hBb/3Qi4OMyxO7JPI=
X-Proofpoint-ORIG-GUID: zWo2Oqp1A-H-7KdOO3Yug-mbotG1yUxn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
That floor is not merely low, it is a regression against the vote the
driver has already made: venus_runtime_resume() requests
kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
called from vdec_start_capture() just before decoding starts - drops the
"video-mem" path back to a twentieth of that, where it stays for the
whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.

Add a decoder bandwidth table.  The values were computed by running the
downstream msm-vidc-ddr dynamic bus governor
(drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
msm-3.18 vendor tree, which is the tree matching this SoC) over the
operating points below.  Two adjustments were made for upstream: the
model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
and the DPB/OPB split was described as the driver actually configures it
- a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
below.  As a cross-check the same harness reproduces the 1920x1088 rows
of the existing sdm845 table to within 2%.  Like downstream, which clamps
every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
above 3388000 are capped at that maximum.

No encoder table is added: the governor's encoder model does not produce
usable numbers at 4K with the VMEM size set to zero, and an absent table
leaves encoding exactly as it behaves today.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..3a7e27597338 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
 	{  108000,  75000000 },	/* 720p @ 30 */
 };
 
+static const struct bw_tbl msm8996_bw_table_dec[] = {
+	{ 2073600, 3388000, 0, 3388000, 0 },	/* 4096x2160@60 */
+	{ 1036800, 2711000, 0, 3388000, 0 },	/* 4096x2160@30 */
+	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
+	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
+};
+
 static const struct reg_val msm8996_reg_preset[] = {
 	{ 0x80010, 0xffffffff },
 	{ 0x80018, 0x00001556 },
@@ -809,6 +816,8 @@ static const struct reg_val msm8996_reg_preset[] = {
 static const struct venus_resources msm8996_res = {
 	.freq_tbl = msm8996_freq_table,
 	.freq_tbl_size = ARRAY_SIZE(msm8996_freq_table),
+	.bw_tbl_dec = msm8996_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(msm8996_bw_table_dec),
 	.reg_tbl = msm8996_reg_preset,
 	.reg_tbl_size = ARRAY_SIZE(msm8996_reg_preset),
 	.clks = {"core", "iface", "bus", "mbus" },

-- 
2.47.3

