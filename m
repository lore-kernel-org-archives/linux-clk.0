Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361219;
	b=rj+Yrc7tEYojcn98PMjrqBvMJbpQ4OrkmbOE9Nz3+lna2xiS3jewIVpRCjBziNcyHGz/
	 F9AWgfj08HFUn8ZdJ20OEqaBFjAoKDSlDxb71sdtkO0tCEGm6Rz1a3ZHt4pzWq/R/x8MJ
	 1zTA8pMRkYuXygtxRC4Rt6ikMATKnIfuXLcUIb+2Hyavh2uNgXTzr4P844PB0F9hx7Lw6
	 GIGOXjrWSGcK2qjeE0Dd+DIhExngwgkg3mSTL0a/Qm4TUcKR6HHgToFaj33fzA0RVapMH
	 0a62S/s4cWYQ3V/886iep2PgetQeEOX2jUDQbHxycNBSQDhDCrwbn+DM3rjzMnVzPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lWHGYYY6DNpZwH6nxrajxCY4N+kVSJQ72rGzXlQcDuk=;
	b=P9p7GgOHwH9WRR8LiOo1d7eKtKw/YJVjqH7GBxNUrIKV3T9NliJ3hSWapPz2gaFMTPOM
	 Giwqudfw0R7K6oroRbISQiAfnj4z7wtRBSxXKmwkJ1SdARoADp1F9zElpiYiEsH4eCLd8
	 xHvWzTtTXbQDWJBtJWd2AsONlhbSkqMpmrrS6JhRsUQ0BnWxpdDwLq8fKzihzv6SfF1+r
	 Hve+2tr3xwIibxBgN5LUdYtsYyul7PPxFFqyNUcqiiBLu0JQ1ZzUtKfpP7+eK1qq2etBP
	 MalmJkDLdnZtYCJxAlNWM1w7W7cfW7IGsr+9PJjvpT9QPbqquAo35ZkHEdPtwCYiPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG98AWvn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD2Crc+U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E662E606A321
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E662E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG98AWvn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD2Crc+U
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7voD01813931
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lWHGYYY6DNpZwH6nxrajxCY4N+kVSJQ72rGzXlQcDuk=; b=aG98AWvnhze1LV5q
	cNZvlTnpfppzui9RzqzZ9N2W929eSmjb2ktcpwtxjPgaIRJEZGafr4sfOQxzCESx
	iu2IRo6IYBhd1dJlbg/RbYFGHrQDPTMzRo/6M3tR/Atg+r/wd7PL4jxUEd3SE0Wq
	XfR0sxUZ0h6echEJydZMCxG5jHYl1MAjwYDwU9FQJQh8PVMO65ZIDYlSmBrNmSOP
	B6Qn/w7jOumEGTApqrTr6Qjha8M6uVePgRGn3F8F+o6MGY33IcukCWsJ78jvjIde
	BEQsio9CobXQxs76+0lSmAJnFF4exB8uo7P+Aw9YYGiUq+7raBnoA3CC2yOggr/o
	UAmiIQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp2dnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:57 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5621f3d78a3so23143141cf.1
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361217; x=1798966017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lWHGYYY6DNpZwH6nxrajxCY4N+kVSJQ72rGzXlQcDuk=;
        b=HD2Crc+USYj4W0qxWTpQIKZpIVDf36wL2nYW40XySdfQy9uAn5o60E/k98FY/T4lyy
         OT8LwOkZWk6O8EHO46lHMt+MfAW3rbniybjvotr2X6oahR0NkeQGy2YEbSXNMw4VATA/
         26fkcZ+9XlnBK5bLh5tlq2DflYGXS4+vXRdVayQniPqL0HsTV6Ahzpn+4fIfHz5L7u8a
         a+FvOygG7FMx5GLNItvpi+ELi2kU5CnkeUDOfVHo5xL8zv1vWSOBa4ZG+vIhvB2+MXbo
         I03/8mIzctSPgQ70hf0ImBKvJ7/2wIeaTrc6d8MzQYroxyDZocDBTOc/5W5Gt0owOwLP
         HlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361217; x=1798966017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWHGYYY6DNpZwH6nxrajxCY4N+kVSJQ72rGzXlQcDuk=;
        b=ULYi57oQRed6pSeYBeR3b73JFfqzfzrKgFuV2iOWdFk+WdaxWkbQUF0omhL1zCfjE9
         TkKJ9S5Fj03HCmlj3DIYK2X8LJGFKV6xHK7eudPkCUe5pLJhpg8nT4YescC4oGWJaqLH
         UR446Hi2lKuwVtSUCmefCsdtQ0570QgHKGFDYN3TL4iQ300074tCwytSr1UKNBwxGTzx
         0EAUES2R4NMZPa2ph7vMz6nulygIQDlgTq97ldfrJtbnv/+SV0gQjJ/gKLafVSgmujep
         wWGE8731Y7Fp8+t8TgpEZRclekeEISELl3lHYwhnboGX5+Dr/ezG2Jzqul3cDJFw/w6F
         uaaw==
X-Forwarded-Encrypted: i=1; AL+hErEmivMjKTe/CIpR3qGF8AXkc7bC1GFFK1KqATiXdcYztovrr7NHzZ5zjteSh9vnfdIphOVBxZDGHp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH72gRaS1GKzmwWk6W1N38NOizTO1mQNtaJQzm/PDdtCyjpr2EW
	p98V5FNnNq6SCtNV4/ZWwB7aVzmSLTfWVi01k9a1zqKvbmJWbaG5kZAl5rfW8hfZYUk9egdzFma
	oP/2g9+xfOLurWGJyshojZlkJEfacqGt4F1yqNMKS5OI/keqVn8cGoajV4u72Z24=
X-Gm-Gg: AZFdTZfDDnnpK/4kK7pK2WFcgQ1CXPTA8/bvwY8/0ZYW/yBaWvIgbzP6k/XmuxNLWAr
	BcvXaDo/U6WOlRipnA2BmMuBRl25Pm+cRCDMu4Rsq8yeKaDEmuWqtHq9KqVybqJH5lKtXbjRYhr
	XD4xWCr0En3LCJGgUczla1WnH1DhkIfS5ihvcKrwGUIlMdRnIhZByAE8XG2J9u0tovjpcbVbgPl
	c0j21oolVqi2NyB05F3uer4Rk6JQykoyKzJcmZmXDpC70WstYBV4gaqGbds+VyR0Byy/TjhbjZO
	DPix14dRqP+iuLH+zNufBy8P7XHZf/VIiUnKxRsVT32ieTdCZ2FQ4wbF2ouMU9B6sMt/ZpAHmax
	rN69wr9boK80+UQ4Frj1PdDq9+oLQiSQV1dWV0mM4vOs0Fyeb1BEuQ3PA22/ewQvmSU1jJbWlGz
	+7jIDARjkvwmUkyjAfE0ZuDGp4QMKVNaRFCYtP+g4WjwVmG6td+DSaTGKb5M5q09oKgH9lL+8c
X-Received: by 2002:ac8:5a10:0:b0:560:6264:4e0c with SMTP id d75a77b69052e-5608f3c0409mr285530861cf.10.1798361216744;
        Sun, 27 Dec 2026 00:46:56 -0800 (PST)
X-Received: by 2002:ac8:5a10:0:b0:560:6264:4e0c with SMTP id d75a77b69052e-5608f3c0409mr285530611cf.10.1798361216198;
        Sun, 27 Dec 2026 00:46:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:33 +0200
Subject: [PATCH 3/5] remoteproc: qcom_q6v5_pas: Enable the SLPI IMU clock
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
Message-Id: <20261227-sdm845-imu-clk-v1-3-13d6b5290782@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6828;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xbDLymogx/FssXwxXsC9Y31NDtY4IJ/ae4MjbX2DKVw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBtKoXkkBWBn9jGUGAa15x4mpkxyhdjXjVyc
 uDVp31pQdGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbQAKCRCLPIo+Aiko
 1Tv8B/9LeDz7gjg9aw0l7qiu1k1hf3spyl5WU6zxHa5R8T7e+BGsOXRrRGIgo/ZH+fukzSoihum
 mCohhArWEEBTTsQwn6iGY4IELFT/HoHXkR8RkwrbdtEhRY9CFS/s1cyhg1rDlPctW+VW0sOTiCF
 RBwd1RvnHmlw5+S3u6ZvbdsGQYbnFCSWqB9jsf1eKjcMef/luZNGVHAEXyhHRLVCfeyg/3xKBjy
 SUGdgmCITvF4rH5GDPSIOxCmqRuCTarAf1mUgZWhLyJiPa2zQ39ot3rs6vWxqkTsWIPNRbq+/Wu
 dv3G9FfcW7245UnYi+ZLWktQiH/08fawW6x5DFgCg5sQwoiu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: LWqVOWnubQrhkL3TSdypA46bgUnf7XgE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXws7quGeCDFyI
 EWc8NezKEdSvpWOVctjM5ONJWYYSfpQAC9KUSkWqMsVpIcKFoPphCM7elhTrlyzVlqsHQOEL0GY
 d7xWI6hW7HJ8Ri7nZCzYBrR5LMqyit8mUxr9wSNMKUPfpej0qCK2PuCO1UJ9AxYmdy/o1IgPii9
 L8PDfQSlgFl8Cj/u7xWd8UeHWwVoLBhlwlh19qzniMpz3qIpB329O2OLoYBcK5zNKjnbgeIgXtg
 UHZpE7cIFUEKAplpItMVH9UdAAkf1Ta9XXvBLywyYWVgSJ5rwvf1OIAcy3sq+mWkaBDl7ytfL2c
 ts/PjoT84jxIDFAp5ZuGygvJfEc9a42tT8YBsUQmPxRuqpCGjm0RBcQR6tBTP7WTvQZF/Kx9Wfx
 +rOnQ2gTMHJOyHnRYrXiqVgz5GBxbMBDE08ZBh57XMBiilM8x+nsrwHpAH5+LexVxZtuppDlGU5
 Y/UVjxEBYlkVniN3KQw==
X-Proofpoint-GUID: LWqVOWnubQrhkL3TSdypA46bgUnf7XgE
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30d081 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Ea-OIbxUALZu7XEf4FQA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX+NUEOH2sQa4t
 xHfSeZuYg83vw/pN6iCo91oPn5atGzDUc4ogFEUf4CcTrIMB9i7KnyD/a7ZFYDP87EfLUEFDswZ
 gNn3SJTB8kGUBdGAk0a08slHkXQox50=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

On boards where the IMU behind the SLPI runs from an external clock,
the firmware cannot enable that clock itself, and without it the IMU
never produces samples.

Get the clock from the optional imu subnode, apply its assigned rate
and parent, and keep it running while the remote processor runs. The
clock usually leaves the SoC through a pin, so select the default pin
state of the imu subnode together with the clock and its sleep state
while it is off. Pin control handles belong to a device, so create one
for the subnode, keeping the pins described next to the clock instead
of on the remote processor itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 156 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 155 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..8c0ef7fca54d 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -9,6 +9,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/clk/clk-conf.h>
 #include <linux/delay.h>
 #include <linux/firmware.h>
 #include <linux/interrupt.h>
@@ -19,6 +20,7 @@
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -94,6 +96,11 @@ struct qcom_pas {
 
 	struct clk *xo;
 	struct clk *aggre2_clk;
+	struct device *imu;
+	struct clk *imu_clk;
+	struct pinctrl *imu_pinctrl;
+	struct pinctrl_state *imu_pins_default;
+	struct pinctrl_state *imu_pins_sleep;
 
 	struct regulator *cx_supply;
 	struct regulator *px_supply;
@@ -305,6 +312,42 @@ static int qcom_pas_map_carveout(struct rproc *rproc, phys_addr_t mem_phys, size
 	return ret;
 }
 
+static int qcom_pas_imu_select_pins(struct qcom_pas *pas,
+				    struct pinctrl_state *state)
+{
+	if (!state)
+		return 0;
+
+	return pinctrl_select_state(pas->imu_pinctrl, state);
+}
+
+static int qcom_pas_imu_clk_enable(struct qcom_pas *pas)
+{
+	int ret;
+
+	if (!pas->imu_clk)
+		return 0;
+
+	ret = qcom_pas_imu_select_pins(pas, pas->imu_pins_default);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(pas->imu_clk);
+	if (ret)
+		qcom_pas_imu_select_pins(pas, pas->imu_pins_sleep);
+
+	return ret;
+}
+
+static void qcom_pas_imu_clk_disable(struct qcom_pas *pas)
+{
+	if (!pas->imu_clk)
+		return;
+
+	clk_disable_unprepare(pas->imu_clk);
+	qcom_pas_imu_select_pins(pas, pas->imu_pins_sleep);
+}
+
 static int qcom_pas_start(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -314,9 +357,13 @@ static int qcom_pas_start(struct rproc *rproc)
 	if (ret)
 		return ret;
 
+	ret = qcom_pas_imu_clk_enable(pas);
+	if (ret)
+		goto disable_irqs;
+
 	ret = qcom_pas_pds_enable(pas, pas->proxy_pds, pas->proxy_pd_count);
 	if (ret < 0)
-		goto disable_irqs;
+		goto disable_imu_clk;
 
 	ret = clk_prepare_enable(pas->xo);
 	if (ret)
@@ -407,6 +454,8 @@ static int qcom_pas_start(struct rproc *rproc)
 	clk_disable_unprepare(pas->xo);
 disable_proxy_pds:
 	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
+disable_imu_clk:
+	qcom_pas_imu_clk_disable(pas);
 disable_irqs:
 	qcom_q6v5_unprepare(&pas->q6v5);
 
@@ -464,6 +513,8 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (handover)
 		qcom_pas_handover(&pas->q6v5);
 
+	qcom_pas_imu_clk_disable(pas);
+
 	if (pas->smem_host_id)
 		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
 
@@ -658,6 +709,105 @@ static int qcom_pas_init_clock(struct qcom_pas *pas)
 	return 0;
 }
 
+static void qcom_pas_imu_dev_release(struct device *dev)
+{
+	of_node_put(dev->of_node);
+	kfree(dev);
+}
+
+static void qcom_pas_imu_release(void *data)
+{
+	struct qcom_pas *pas = data;
+
+	if (pas->imu_pinctrl)
+		pinctrl_put(pas->imu_pinctrl);
+	device_unregister(pas->imu);
+}
+
+static int qcom_pas_imu_add_device(struct qcom_pas *pas, struct device_node *np)
+{
+	struct device *dev;
+	int ret;
+
+	dev = kzalloc_obj(*dev);
+	if (!dev)
+		return -ENOMEM;
+
+	device_initialize(dev);
+	dev->parent = pas->dev;
+	dev->release = qcom_pas_imu_dev_release;
+	/*
+	 * Only the pin states are taken through this device. Leave its fwnode
+	 * unset: fw_devlink would otherwise make it a consumer of the IMU
+	 * clock, and as no driver ever binds to it, the clock provider would
+	 * never get its sync_state() call.
+	 */
+	dev->of_node = of_node_get(np);
+
+	ret = dev_set_name(dev, "%s:%pOFn", dev_name(pas->dev), np);
+	if (!ret)
+		ret = device_add(dev);
+	if (ret) {
+		put_device(dev);
+		return ret;
+	}
+
+	pas->imu = dev;
+
+	return 0;
+}
+
+static struct pinctrl_state *qcom_pas_imu_lookup_pins(struct qcom_pas *pas,
+						      const char *name)
+{
+	struct pinctrl_state *state;
+
+	state = pinctrl_lookup_state(pas->imu_pinctrl, name);
+
+	return IS_ERR(state) ? NULL : state;
+}
+
+static int qcom_pas_init_imu_clock(struct qcom_pas *pas)
+{
+	struct device_node *np __free(device_node) =
+		of_get_available_child_by_name(pas->dev->of_node, "imu");
+	struct pinctrl *pinctrl;
+	int ret;
+
+	if (!np || !of_property_present(np, "clocks"))
+		return 0;
+
+	pas->imu_clk = devm_get_clk_from_child(pas->dev, np, NULL);
+	if (IS_ERR(pas->imu_clk))
+		return dev_err_probe(pas->dev, PTR_ERR(pas->imu_clk),
+				     "failed to get IMU clock\n");
+
+	ret = of_clk_set_defaults(np, false);
+	if (ret)
+		return dev_err_probe(pas->dev, ret,
+				     "failed to configure IMU clock\n");
+
+	ret = qcom_pas_imu_add_device(pas, np);
+	if (ret)
+		return dev_err_probe(pas->dev, ret,
+				     "failed to create IMU device\n");
+
+	ret = devm_add_action_or_reset(pas->dev, qcom_pas_imu_release, pas);
+	if (ret)
+		return ret;
+
+	pinctrl = pinctrl_get(pas->imu);
+	if (IS_ERR(pinctrl))
+		return dev_err_probe(pas->dev, PTR_ERR(pinctrl),
+				     "failed to get IMU pins\n");
+
+	pas->imu_pinctrl = pinctrl;
+	pas->imu_pins_default = qcom_pas_imu_lookup_pins(pas, PINCTRL_STATE_DEFAULT);
+	pas->imu_pins_sleep = qcom_pas_imu_lookup_pins(pas, PINCTRL_STATE_SLEEP);
+
+	return qcom_pas_imu_select_pins(pas, pas->imu_pins_sleep);
+}
+
 static int qcom_pas_init_regulator(struct qcom_pas *pas)
 {
 	pas->cx_supply = devm_regulator_get_optional(pas->dev, "cx");
@@ -988,6 +1138,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	if (ret)
 		goto unassign_mem;
 
+	ret = qcom_pas_init_imu_clock(pas);
+	if (ret)
+		goto unassign_mem;
+
 	ret = qcom_pas_init_regulator(pas);
 	if (ret)
 		goto unassign_mem;

-- 
2.47.3

