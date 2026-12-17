Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522775;
	b=tCWgChSnbAjdfLqr5KYJ/W25/w37hwLgYcm7q73SbitIFv+o6Rrz19daMlAarfERqCu3
	 D1mKN+Em19XguCObo7sDMrgJ5V/T9ceHrqluAT3yjgaC4pWOCx4qqicGL+Lqfw870tajU
	 zknekSeQVswHH53oUV1+KodDao18orjDRbxzAO8O9nvr9auqk4X4enNzwcQ/m0R1oKG9l
	 GeH8wBemN+E9UZKzAgl6pQYSRIzmj176LqeW+RnU0JQa52NI7L9M/RoLVnagPEx2Y6UA4
	 Cp2gjLEGz4alB8r1BzAViFCuo7dUyUOmsO0CKTyLvraTLCJGVgz2K5dUjy9FGCafhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
	b=x/ApjOAI4/PqpkX4bAaDO245Z7jABc7iXCbKYg1phv2gDGcWuolAru0W8+56NbZxg4lW
	 yXLEMYeIUuIva6yGlYpBz14xU7hfIfNYsd7Tt8rdvJTvrjbp4kwF5mSBnYIbaY4PGPlHF
	 RleuypdvdLJ6qrJ0hTuILcsOWG+ZpVpD4efYc7TvuVBwdbSffdmeEI2Xich/1Zq58CQlE
	 H4jgKjPkutmZr2u+lOoIXXy5IW1MpHbSxDINidJwOTpmlA/0z8R9hO13yB1NHfCJyF/8/
	 8+nY5UjXppwwRF2kENys9vB8CcKaE2bLDEkChvzOlVB1BLZdc6YFp5PReEKHLY50cjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j360fusW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WG/tAjJ3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB111606A6AB
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB111606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j360fusW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WG/tAjJ3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcdu43862754
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=; b=j360fusWB70PLakd
	lL9gCSHrd4nsi64ndlvW65u/F4sdePOQPjm1nc9v+Axc/m34AjDIUJXvBUjPRWAi
	4kJJT4Dt4BG/MSxvjuhFs/2b/2id3Cvo+0dvZr7EZhE0ufhcifGvfedQsADnY/dF
	Fxq7caB4g5zbgFmzi/4AyydkUgonbHBHnqvDZYjjP+96yEIHHGVpLSBwfaXbLxg+
	8r+gYSpbx9t28JVwiXkJOompXE/HZ9yBgLPgDy0F0RH4Nh/ivsANDw94fMZtQCW+
	XsF2mdLUQM17xlX4+xRXeFFh4uBvb7y9OGGVBZrabn1F1vN1eyJbExDES96bEA58
	/SI9zA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq689xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9806756ea40so477990241.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 07:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522773; x=1798127573; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
        b=WG/tAjJ3HPw0zLNzIJuyGdYxO6G9w0PmBGW/KDG+Wd0/8vfqE6ULFnogvle9cUw9gc
         eH9UwjZxJarP7651hLnnZOmbW0oC+MPSmPIL5sqrRpuZU8eDS+M3jJTgFFmEMlFxw+LD
         F2ot0V96UptdGTHeoj+4xhTQ+7QNYu8aD/CKHcvmfqek2xm+yNF+UhPkmtS/0QbBTG3f
         TnU3Bdl/9jbDc4rQl2CVBGgpZwKgztRZajYGMjsOwXoKWMzs2lhKNDS8OuCbHioaQIBr
         btljUV2HwxXQ5TtQaigCg1cFc0sa7lGcqsFt5E3d3/LJVBQMfQFb0Na3n9/BRiuX1K73
         C53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522773; x=1798127573;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
        b=NH5URImfS0Pg4EeRq3w1fzNYe6E1BUpMX6c2QIdCZAlYjrNuZJREa1ATEkTscETLga
         oSOaHE1h619uf4/5aTu9BTlEYb9jvFnZ4ivVKIGi5ElJuo3O2YxFoKgMscIr734PukC0
         rRcYKE8oYWEX1ileOS+QyxO/1MZhgQobOaBpmQkfFTtQ5OTpnfjU5sZvdNxwtOXTu/VS
         9KuFXwSM9U61qZeRVIV4pjChvkV0aj6I5Rm820f85/Cgo3R+iyc52gmsWKFrp27uplI+
         ue8YVDb4TE+iVU+o/zUe9XWTZTuf4nxeaTaE8tZRwZBiLVd0ZxT2MicdIrXVvV5fIzuf
         Xe7g==
X-Forwarded-Encrypted: i=1; AL+hErF4FpXpEmW99z4I5Iw/H2F9IByWHIHOqDgtScnHGzls+0Aaj/U49/L8HsNqNmHxCJcK35hKuzpZ44s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7fnwokhPk4sMKFdaXrAw4p4l+KTXxV9LDobcAmjWO1TQZebpd
	pBEOeO3jmtR5oGi/bZDD0CEtKNmQ40ZXSpcMW0rk9PeFufT5CBZnO4wVxmC5odYritUVzRElorn
	IoP3h/t7ClHinquM7/5ko35eeh0tBlWRCOEghw13NnXGc0o+Qn6jN4e76+FQRgqo=
X-Gm-Gg: AZFdTZcf649H+Q8eNp1+QoA4i6wtf7eHzvQ8JlMG+Oy1FNfzVyVHetfjPwiHCe8M5V+
	hsYr/w9LjvZNaZ3svGXRWrstrvO+FSNEWKN5xx621XE6TaxVl2Zle661HnVxF+x8t5CkNoJ4jIp
	oKxiTO4PTUPGv/26+br/dWVFYT+3MSf77V2PckKwHLetICoNyNshOgDj/df/6WaA9zn57aK3ifJ
	ZRPYcNpdpz7bxqDVGag2DxE1HCcnmtksxOHdDtAxa2MsS8F3DS6AQBOt57+jIqw7/eZqHQlFL7v
	SQ08paq+OQnHmycIVnkg8MApV0ZIYGrTeemhppjbuZzlHYHmm9wdHuQ5AUvId+2PUWff//nCTrY
	3EdD+sc7NTOOz86fyNUF07Q0jXXmvw5nV3CzUB+9wv+N+wohZ1MJlTIa01v7KReWi6XiBuiDRbe
	Nox9E4mdncL1Fq64CJkPYbi9DHpFYYgypAc0pocq4ELF9jxG34DSGMW/qnr+X/SFVI4a+Ibo31p
	w==
X-Received: by 2002:a05:6102:3c91:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7dd6c35a9d4mr1116545137.25.1797522773305;
        Thu, 17 Dec 2026 07:52:53 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7dd6c35a9d4mr1116527137.25.1797522772860;
        Thu, 17 Dec 2026 07:52:52 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:43 +0100
Subject: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5279;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QMZD1ijR+z6w8gqKXPRIMeP9/85t602MKcqLKDtqKGY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLGkbdDf0zxrg8UIC0ooj9GxoDkvcS1i2cA
 jupaDpM+HiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w9IjD/9Is4l1iUvypBAUnlM2eJCb/5Lg62HiZQfsGYS/QKBpJYlGaq+FHsKVO0HIelNZ0nmR117
 rD9MF+dcjI7feSLbppao2XlJDoY/11QZIaiTJxykXOkl7LClTuGWjr3AUmfhS0aF1lQ/WkxkT2/
 SNV+Su1M+LyJLGnty7SpwgemYmp6Dkx5ZNwvzoj5HHuucu2j7GbZc74/Uyc9lXmroCfVr19YNv8
 DRP8/MVZs4w7zSRT4l0MO7u9CMRDbhMBNz805Xlp2V+xIKyVbRM4n1yFRloQy/Agmtdsp583Hae
 HJzT5GkXDOSu+zFKlUdxLkJzZppV9aKT2/nidJQzkbwBbM8qyp+Hj7g/q8S+0miRdmNl8ejeW+Y
 xHVlOLAfGd7r+UjT7AWRxREjGy9e+ZRCLQtnrSj2PKcCBF4Y73xO+QR5NSJW6wC2qu0hWXS93wL
 yLXMwGYgJjl9OqycOu2ZZDTZhl5QnKd+B8cgbJakfb93hEYKVwfWQUKFVGcbKt7ILivHt/AxgeY
 +bV9PvQXQ6gKq9LMVUnxlcFRjbH3M6PdH71Jn1KsQSylXxTwodeY6rGcQNkBHPakqHcooLP6r2v
 /faLOvI8pBwCefZrh0+CeRYtW9hnDXQbpKL1Mv2p4YFzUwSRz/SJdVhOB5qDdHm65U189mAXk7/
 osUB5a/FNnpxQIQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX+xM/m6DypK48
 MR3n25iYoxYVgvkvpqEKWCIYDgklWcgrqUyYaZmOu0JnXgfAeOqBoZeJgHct/oMMh7HmfBOPZ4m
 M4/k4cOguurjL0L2HFyF+rIazK8xHenJ0o25SetQ0II4Bz5fAy8FitFyggmq0cwtpaqvvxjO8WF
 mrhXdBPx91pl4Za4t2fF+Xs++SykM6nnFbIco9/hQ8RnWR6ZKah21N/mo8cvHfdmppYpYFXDm69
 wY7nGcJovteQO1EZqlKkGSu5rvri4LEntVmpuDlWaZ8RuDeTdMT3RKhGVJz8RhHAFuoSisHa2sL
 6neL/N2zrrYi0EX3TGCzP72ymPh12x3Npc0N7byH3rup+1pgmMyk2QKLHWDECmM/5iyChX+T7PU
 fPfbDpkNGppeMtgyox/OWBPgHoMJUmCpiepHaS9AkdOruew8uxmgWyrsn2RiY+IctOhRfSm0e9x
 5eCzRPFff09sh2JJyZw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b240556 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=yykANiUxh_fMfh7uLcIA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXzMSmTZ13YJ1M
 N7c63iaGBuXey3mFBUmND7kA7AEBDDPijRD808Jx2TeHKQwR+DLY4a9YzcUw8cy1oDycG3ClpRs
 ch1tR/hA0dX0AmBk/AMWzcfvm8JgmBs=
X-Proofpoint-ORIG-GUID: xx0B4d9Gzs7A9Gce3IG5ygA2HCoiRwDq
X-Proofpoint-GUID: xx0B4d9Gzs7A9Gce3IG5ygA2HCoiRwDq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

The main GCC on the Qualcomm Seca SoC is compatible with the Nord one,
except that the QUPv3 wrapper 3 is not part of it (it lives in the NW GCC
on Seca) and that the PCIe link AHB and XO branches are at different
offsets.

Add a Seca descriptor which drops the QUPv3 wrapper 3 clocks and reset,
and uses the right offsets for the critical PCIe link clocks.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-nord.c | 87 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-nord.c b/drivers/clk/qcom/gcc-nord.c
index 66080f653f96e..38c8c60c65d24 100644
--- a/drivers/clk/qcom/gcc-nord.c
+++ b/drivers/clk/qcom/gcc-nord.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk-provider.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
@@ -1807,6 +1808,40 @@ static const struct qcom_reset_map gcc_nord_resets[] = {
 	[GCC_TCSR_PCIE_BCR] = { 0xb901c },
 };
 
+static const struct qcom_reset_map gcc_seca_resets[] = {
+	[GCC_PCIE_A_BCR] = { 0x49000 },
+	[GCC_PCIE_A_LINK_DOWN_BCR] = { 0xb9000 },
+	[GCC_PCIE_A_NOCSR_COM_PHY_BCR] = { 0xb900c },
+	[GCC_PCIE_A_PHY_BCR] = { 0x4d000 },
+	[GCC_PCIE_A_PHY_CFG_AHB_BCR] = { 0xb9014 },
+	[GCC_PCIE_A_PHY_COM_BCR] = { 0xb9018 },
+	[GCC_PCIE_A_PHY_NOCSR_COM_PHY_BCR] = { 0xb9010 },
+	[GCC_PCIE_B_BCR] = { 0x4a000 },
+	[GCC_PCIE_B_LINK_DOWN_BCR] = { 0xba000 },
+	[GCC_PCIE_B_NOCSR_COM_PHY_BCR] = { 0xba008 },
+	[GCC_PCIE_B_PHY_BCR] = { 0x4e000 },
+	[GCC_PCIE_B_PHY_CFG_AHB_BCR] = { 0xba010 },
+	[GCC_PCIE_B_PHY_COM_BCR] = { 0xba014 },
+	[GCC_PCIE_B_PHY_NOCSR_COM_PHY_BCR] = { 0xba00c },
+	[GCC_PCIE_C_BCR] = { 0x4b000 },
+	[GCC_PCIE_C_LINK_DOWN_BCR] = { 0xbb07c },
+	[GCC_PCIE_C_NOCSR_COM_PHY_BCR] = { 0xbb084 },
+	[GCC_PCIE_C_PHY_BCR] = { 0x4f000 },
+	[GCC_PCIE_C_PHY_CFG_AHB_BCR] = { 0xbb08c },
+	[GCC_PCIE_C_PHY_COM_BCR] = { 0xbb090 },
+	[GCC_PCIE_C_PHY_NOCSR_COM_PHY_BCR] = { 0xbb088 },
+	[GCC_PCIE_D_BCR] = { 0x4c000 },
+	[GCC_PCIE_D_LINK_DOWN_BCR] = { 0xbc000 },
+	[GCC_PCIE_D_NOCSR_COM_PHY_BCR] = { 0xbc008 },
+	[GCC_PCIE_D_PHY_BCR] = { 0x50000 },
+	[GCC_PCIE_D_PHY_CFG_AHB_BCR] = { 0xbc010 },
+	[GCC_PCIE_D_PHY_COM_BCR] = { 0xbc014 },
+	[GCC_PCIE_D_PHY_NOCSR_COM_PHY_BCR] = { 0xbc00c },
+	[GCC_PCIE_NOC_BCR] = { 0x52000 },
+	[GCC_PDM_BCR] = { 0x1a000 },
+	[GCC_TCSR_PCIE_BCR] = { 0xb901c },
+};
+
 static const struct clk_rcg_dfs_data gcc_nord_dfs_clocks[] = {
 	DEFINE_RCG_DFS(gcc_qupv3_wrap3_qspi_ref_clk_src),
 };
@@ -1824,6 +1859,11 @@ static const u32 gcc_nord_critical_cbcrs[] = {
 	0x52468, /* GCC_PCIE_LINK_XO_CLK */
 };
 
+static const u32 gcc_seca_critical_cbcrs[] = {
+	0x52488, /* GCC_PCIE_LINK_AHB_CLK */
+	0x5248c, /* GCC_PCIE_LINK_XO_CLK */
+};
+
 static void clk_nord_regs_configure(struct device *dev, struct regmap *regmap)
 {
 	qcom_branch_set_force_mem_core(regmap, gcc_pcie_a_pipe_clk, true);
@@ -1844,6 +1884,12 @@ static const struct qcom_cc_driver_data gcc_nord_driver_data = {
 	.clk_regs_configure = clk_nord_regs_configure,
 };
 
+static const struct qcom_cc_driver_data gcc_seca_driver_data = {
+	.clk_cbcrs = gcc_seca_critical_cbcrs,
+	.num_clk_cbcrs = ARRAY_SIZE(gcc_seca_critical_cbcrs),
+	.clk_regs_configure = clk_nord_regs_configure,
+};
+
 static const struct qcom_cc_desc gcc_nord_desc = {
 	.config = &gcc_nord_regmap_config,
 	.clks = gcc_nord_clocks,
@@ -1856,15 +1902,52 @@ static const struct qcom_cc_desc gcc_nord_desc = {
 	.driver_data = &gcc_nord_driver_data,
 };
 
+/*
+ * The Seca GCC is the same as the Nord one, except that it has no QUPv3
+ * wrapper 3 (it lives in the NW GCC on Seca) and that the PCIe link clocks
+ * are at different offsets.
+ */
+static const struct qcom_cc_desc gcc_seca_desc = {
+	.config = &gcc_nord_regmap_config,
+	.clks = gcc_nord_clocks,
+	.num_clks = ARRAY_SIZE(gcc_nord_clocks),
+	.resets = gcc_seca_resets,
+	.num_resets = ARRAY_SIZE(gcc_seca_resets),
+	.gdscs = gcc_nord_gdscs,
+	.num_gdscs = ARRAY_SIZE(gcc_nord_gdscs),
+	.use_rpm = true,
+	.driver_data = &gcc_seca_driver_data,
+};
+
+static const unsigned int gcc_seca_absent_clocks[] = {
+	GCC_QUPV3_WRAP3_CORE_2X_CLK,
+	GCC_QUPV3_WRAP3_CORE_CLK,
+	GCC_QUPV3_WRAP3_M_CLK,
+	GCC_QUPV3_WRAP3_QSPI_REF_CLK,
+	GCC_QUPV3_WRAP3_QSPI_REF_CLK_SRC,
+	GCC_QUPV3_WRAP3_S0_CLK,
+	GCC_QUPV3_WRAP3_S0_CLK_SRC,
+	GCC_QUPV3_WRAP3_S_AHB_CLK,
+};
+
 static const struct of_device_id gcc_nord_match_table[] = {
-	{ .compatible = "qcom,nord-gcc" },
+	{ .compatible = "qcom,nord-gcc", .data = &gcc_nord_desc },
+	{ .compatible = "qcom,seca-gcc", .data = &gcc_seca_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gcc_nord_match_table);
 
 static int gcc_nord_probe(struct platform_device *pdev)
 {
-	return qcom_cc_probe(pdev, &gcc_nord_desc);
+	const struct qcom_cc_desc *desc = of_device_get_match_data(&pdev->dev);
+	unsigned int i;
+
+	if (desc == &gcc_seca_desc) {
+		for (i = 0; i < ARRAY_SIZE(gcc_seca_absent_clocks); i++)
+			gcc_nord_clocks[gcc_seca_absent_clocks[i]] = NULL;
+	}
+
+	return qcom_cc_probe(pdev, desc);
 }
 
 static struct platform_driver gcc_nord_driver = {

-- 
2.47.3

