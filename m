Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701604;
	b=wCDkK7bMTzNadVpMbEMkbdqkeQxJyW207zfqDExja+Jj41FMsV6Wc3cl5/oiN9+1QVv+
	 PGVhnPkz2MgfneFmQ6/E3GfxMQGrAjcINOzuFcE+hCFvy3cAKAUs6RwE7YOOYlD6YCzjz
	 K66Yff3fH6hADTmzlWe0xHIu0/UuOuHq2ozY6wpjFHheg0qMEZzH5DyQm5KDmV6Oyuc+H
	 BB9LIJw4hDxbqt+ht5R01MP9XLbCcSi/qf7r2t3XqyOZvrBq0P4lSpF29sIVjEfbOFyWx
	 CaFKZmirWE/eS42Z2V65BgrZCirxDm7RZJ4y3YLwn9RGY+c2TAHfr9GVWeq+toGplMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
	b=OSFcBbzQU4/dI5yRNZiromAMR+GnTBTd4CqjJbKSx4md/BYoEWa0hCUcoWssmC0VJ0iV
	 8FzZs7laKA/7AI46ZT2/c2n2X/235cLmdCrDO9+IUh/ENP1v2XVojfxM7hMa4pNxgUHa+
	 RIznEowEZK/fnFZBo3uXVrscc/jEUP4/29Bn4jYVSOqqPrW2qgdUbuya+xlIoq6NpDi/i
	 Gf4DyL90GVaAogkTEzYrGI187uYIEiCOONp4kSSIgxaFMivV0oV2srTZnViXYf3IJwCYh
	 I2oqxQClzzKBOCBCKtclBY7CImozNUSMBcXtq8QVhIKGMkeP7A3UiEAdjfxsorQPmtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43551606A32F
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43551606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD+jn12i
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDkRu345810
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=; b=iE+9InSBgnYGBxkk
	1C03tFfu/cxICVbz+0Rud0GotHH5IZHWIhgiNLZ18hk4iqBKhFRZH9iYFMvKhkAX
	3txFa6Pqs/zYLriBIpmd+FMvC+0+2T3tblJQvXbMTzhbjb/x1z89yo+p9t4Ss7kJ
	XHEQ80Nky3J3345liY1/KxVQc+R5aoWq66pjIXXaQFySyXzJMCrfyCmxLJEb8kCb
	X+lsobkWJ+EzpJFycdQexoUQg0A7oUKlT9ybo87/gy20YeBlJGp//r4zlRIf6gQk
	mXKxksl6Sr44PYqcoq4mM7m09X1G6a74XyLBFgLS4YmOeYFzm/FBvHNcCO9hW6AA
	I77CEA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:46:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso42202305ad.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701602; x=1797306402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=ZD+jn12iUpTDVsfNvdR9zlWPtGcym0avuUksYMgrE46Hyq7yH7+YwaEAyC1fMd7nxd
         I4NWdBafV2i3xdjItLTOwFPSRHcQYGgZljbRhqWE9J9/CZV7P5Tfie432N2Z7e8ywAoh
         wApznVBg/5VYOazG718uWdr17kzJYvqfkTGE/ofypB5dVAzxwcXMUhqEjseGcKmPvalR
         p9HwYMuc0VWldujVKCR65M3SioOlUlZ+FkQMNOWwMRJOJjP68H1PFxArmWjJg7AwxsTc
         ZYTscIr7psn8UgKV5hPQg6U40nxyC3SWgyF1g1par2iS38SPu6s3ffmLyQeJIA+2sKU/
         i5BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701602; x=1797306402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=Eaa3nmKv5YEdP/ocW21Kd5Qnqwmsw+HXLwSVwewAcQEua8tS0UosXPGgv5JYXNhxHj
         elp55VSmMIPRGbcr5g8AZFh4MtyUXOXWu35l76EtCrHz9Q+7ZKb1oPlv7oC+NrM2iwnX
         tWwB/12z+ixONo6sB0RdrgqyX/hRbKNXOBD3RWp3HUl+0scFQ2E/q56CSFVVCqMkGgNo
         IBYKTwtepqdMxtEPUvtOnBd74UR6d4h2wg+F/AIDkVNqvKyeMtrXzxwHQ6EIHHkGiRqq
         whKS2kddHldveQi12WR25Kauevmp+x4qqgGvzNRUZyMf0SLDCBl4okB6Ph5W/eKwAcDN
         YjjA==
X-Forwarded-Encrypted: i=1; AL+hErFgqHB9PA7UnJsvjvVdqN9ZfJeeuucr8AEkH9KlU8fLTBAS6sN+EYrDQnmzg8fMDGDqeLKGHXRC4v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbfKKyxmEqrUn4pCn26jMd07/B7ajNI2O+4YvcSTXj4/W8ZLsU
	Uko7TGAzeF6IhCOFmHRGdXeDcRTbl8/093nv7bCFjHKXHtayxcbhAsZDnrmyV8nM2UVjnuu9lIE
	OlwQYa3UNllM52ufETcuoK7qWeUk9Yps9/q9/FQphYShg0K15hNn/vPHODHsdUDg=
X-Gm-Gg: AZFdTZf+ziVDLkrQAKCEkFzhQq6dOCkHGPDTrYpsWe+tY+yfetqgdmB+etfRclH5qxg
	4l2AiuiPTnhel54Jfe4UFWcUMQzXEC2FAdUzif15CiUf7S6Wz/QWYisiL4T5iagEXLC+CDXPbdg
	ilb23hExFWGm8Nj2b/zR/32MN7NY0Hb721ZQCCAOdBNJgYfL9VtfJMRU69YAo4akr6nZ1AK0AwP
	tFa4Xxjp46iGXme3RWMIQr24V9lRIDs0DAc1rSUYpQjViDVK15XHuW1xOBkY3vtV9DCjGtvNEjo
	/QyZbc2fGweihuuecT0oOZIi/Zu+xThaDcURKwdKYXXf+uB1xoYG7OmRQgbsUmh474DpYuiYDp4
	u0wlZsTdbeOTHrv+ShgL8XvLcv180UpZjv9UwS2gCF9DJ7ImI/kV+NKCKEVBIA5FwA2Bd/sreze
	E/gm8i
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592875ad.20.1796701601949;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592535ad.20.1796701601485;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:55 +0530
Subject: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: HAH5eUu-WIPygN9bVII0A0kra-LTM_TZ
X-Proofpoint-GUID: HAH5eUu-WIPygN9bVII0A0kra-LTM_TZ
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177da2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwTNovTZfdm1u
 CoIBIOWy510khs++CpTpYVdTwcF9DhWcrS2Lzo9Wu95pAsfblGq3DVSC57GwJZVUEQKPcOArKJR
 f5h62fsHylydBUatEvedh/Cc7zTkCBw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwou2ptFUU1Ke
 lXPn6fFstAvCUJvrT70RgNgG9oStMz4UFgdQ7D27ukKmKv1U9tGgvVf0p7n0NduoQr0TPzEHjeJ
 h0rIuHYUpMuIZ1Nr1tVemEovVPjnQveHD8feFXBC3Y4KJ4hA6DwKxJagJYbULT9tntdKXRpdLl8
 xGIUWMRryB6dLf8z01SrJi5j5ZagJ5+Z1mrPgx82l8XjxUCvMV+pd7a6hiuVF6SaLPbgTRE3tcH
 uJ+VdEmHc5BvtEUSZTfz3LJRhykuB+IyjvyB2TXQcSPEozo/PM6h9rxWNfIu0iObrR7urzpyaj6
 LSw0C/GQF1q1hDS/FUX3Ey3r0xBvwGSRbAyZZNBSATt+24/HtoeC6ffD/d49EtkRt39hvVDSR86
 6AqXZGTH0JaPx5d+hqGbmsvNb8ECwBYVT51a1wKKdYJGS16gWkaLw38xHUlQMqRzo3m2nRW9T2v
 TLH1osjvEgxiEkGzUhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c3957cf6a1f3affdd0291c868fd02ad..4a58dd107b60402bf25e2a6057e13e66c1659d15 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -4056,6 +4056,7 @@ static struct gdsc gcc_pcie_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_pcie_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_usb20_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

