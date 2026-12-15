Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360713;
	b=ITchO8d3MgBTgQSfVhql13nLETzcVdvnNEtzaEgwdiy0Es7wGIa4OlYSB8uIBDFMmtHl
	 4tR7BfwpxJykCd+G3lvKqWCWes70NOgIiA/RD5e7yc4UKaeUHE9mFk6mtW6FI8lK7j1pR
	 Ij9SH1roVCMnXXBQ8EXmLsXs2+/C4KsZgg04rrE5HacwE2K9zibpdWmblmEP++bZ8BAOS
	 BOZfPg9r37k8z2UIyZZBv1JTkt17AsgGpl67F4VcUfmiJxlVhVrm73d0BLkKcVxPSBAgX
	 XAWIZPgdAdTTpkLw5Qfn5AQoo811lyCwEEMblVGkwtl4gkOpybtB2bZU1Nu7hewkIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
	b=ABd2KeGhaR7a+BKgpRCxRHkbhNPBK2E4rw9HS/DM/1iu/qx8TCaJCeDGIfeWexTQGPZC
	 bYhQ4IywRAcFAxn11kpU+I16vicl5OwaVX9OM8yuNo//xVmbSntQ46MYBfsqg24Wc6sOc
	 pxcl0yrn042HKNo9fo1cojb3oaaPKhvJ0PzMQolw6uU7N3ta3Xr5ZW8wXaZ8smnehIbz4
	 832Se0TYVaWI/3f3rwwS2qDsDmaC9SjETOZGLYRIpqJFEBShXKC7vX16uYHfi+5x1BF03
	 bX67579LkyVoJBW0bQxZQMoqQDh3YzCO5oiPP5C8gjUdDGD3XEk7ptBOG0/6rpr7jOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D09A606A337
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D09A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWaerVyt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGx1P93110118
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=; b=WNEAmK+YyQTdjCZ8
	PMittxc763WAQOykPUOATlMTRyHHHW0cadgJDh9mIVgs2MMSSZ/VQuAoTxHHwvYG
	ZhG2dK3JaupPnEnpaYl5/wszm8SV8TPLCd8a+Hfb7RzSzQdf5LOJB5wUnXzavEca
	CW8I+Tcfyc76/2Bsdg6oHqPCtB2ZCAQ7TThAYXwk8RhKpNxo+eoTeRJ9eyFpHjTg
	UTeb2btTPRxl+7PKJkoqh8iWxZeKpcpD+Kz67Lnic6ILLsmeDPiOB4Y8uYdCb3oc
	uWp+C/7ml3YVzkPNqQNIGF+bfPYXqCvqvS3TZ7XTNeHFMdyqM+oJOXfS//E95iN9
	AeiKbA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43h6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:52 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f23c7782so21238646d6.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360712; x=1797965512; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=PWaerVytYfr7v2wU5Xlx/YU3ZDB8PoGB2uFzdilR3wfWq+7m5xoSJU50ILdkmxESxk
         IqK2tTUoPELoj3EhDeYVBB7fp0cQDPIkbu0uT8/El8CQAa2dLf/uv6fAT5nE7Ip59rDE
         JQqnrAMrAyAwLL9T1vzQNF+KjWPQiyiAC63WUSNC2SMzTsvjL4ryxKgBRFctOOEfpjMA
         nAN30DgKYLCCtVZFxBPFn4+bxaegwdsy4zt6sG+hCECJ+meUcXmIr/mHrhNn0P1Lg3ox
         HsWUeVfNoElr+gfUEbHKpDyY0/rwnmR0P7R2WlLuEuWUlx3vvGMLoX4FavmG9N0m1+N8
         NY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360712; x=1797965512;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=D26GHSEpilL1sieT6r5SJzvTNBpndlMQFYre3ueX6XKkaRJRXf1YJBfJXeIWiu1oC2
         l9Fv79k3b4oWufniK/etWWfBgbJ+5jmT/egAYOv3qOAI9xTb13GxPopf4TpFxispPl0t
         ylfd4ezfnoyEhJQMI1Js2uwSoei+CkQcHG7NCS/bigv66QSF6nRYAf+cMTfd9NGOS3OA
         Xz6rLXQPXVloHOhxCDhCnsoaqqWzmleLXvw0Xv6izH1v4SXeBBeQuJEimGzzckEtdpB2
         bgjr145zs9IWwdzvrvSb6wjl8uMZaaROh7GHXs1Csz9aT6Q5iEbViII4fYI4QnXjMSGO
         YNVg==
X-Forwarded-Encrypted: i=1; AL+hErGeOpL7ms1/J6j+UlYFNsWoVrV9YN/+MRdrSM3n6vJAmI0IlWaHe110An2Mn3JfvJQSMpilUAum+Ro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzmz3TQiAIt2MmhGKxQ89hM9iLY7SknMInYFr9dryUvl3ASu2T
	gmASYVdbQcbjjhkAXPwjOQamfIXxx6sEg3kKv2gh6ra57ZwJAEl7tRNpdoSKHkbNlHck0d6WdMs
	4YwJ9SNtyWJeQoYEv9Ti0jtnSMQ/gucwyzYxXKWNbAVy7V3RADgP0n3aKmBJEWSY=
X-Gm-Gg: AZFdTZeVKa1mLiKMtCYF9MfFqRU/75Y3/REkSmMjT4aflcTsURD+SeFXc1nKXp5GpmR
	zf8B1Fj10gdRT7vtJigL7x83hVEvMSo0c6e1YfaDybpHbM7zWlKEK4HxGYuoK0YTZSenQtF1Es3
	ZPZxie8Bt8AJ68BFIgp+rQoEMnE8JwpSAiCXbC7j/m6W/pcZobnudEgzCB+k3M5sYt8A/3ZIBrS
	1aBjuVYSmxGBIvQmMYVK6f52ue/QO9T0/PmI44uOVgELqmPlOOetNL+yvuWbKj7SukGFEd/kZpf
	nz/bS7lviVtt8vvQPsu46coLBG66q/wGYjJBmSYe40T6VP86FpB39f7ti52neVral+5TEdj+LHi
	nN6uHXOIVHJYIbJj8ZZJPkVIDPRmdKg8ZpPx0uF1cSLwuJQB3ho2aF9oI26yY/XPol7NM5V6hEw
	t1QyJqbvV4+dhWhPDhxHAPL7xxlczhZfVf1LC5Af4QtyqUOeWsQIXNvP84HXPkc5AK7nF9Vxh7
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4839541cf.12.1797360711744;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4838831cf.12.1797360711212;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:40 +0200
Subject: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym+70tMUP5jpNov/pfFZFqusL3zm1NYcNjQ/opwc0VA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8CDy0CMup0GMFdIV0GeDhG4kzy0D+PihRt
 59bR3TceMKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1RW2B/41GOVVWU4of7bSNiXw+irjgLkHHssZauWXV0jh8XIz2W2Nh/r5lYf0DYvU+6TAbvvFPbv
 wz7zNK8EJb6bFfi77/ZZ+vADzMPKWwnJ2FbithcxlhvOi6/CWxGFFMzFZ5K72kf8R2osLXwcAHT
 qrDIrlV1akz8kDs2DoetXgF59cV8oyJTRohsWlFbi0I1LYKVNC1ZVPVjtjMCmRW7q9mbJHnYSxk
 gObBytoNb1FGyAb5aVYI2VwYDD5adLk09apk+DhpJHdXoV0SX0YUb65Sk0cl/73QataLkgAf/Ck
 vDqioT7CmjZfsRcLfEVmJ2Tzqspe7kVJDrIz0VygsH5B3bzK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b218c48 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=-G2FjYHkgHLnUNxFrX4A:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: IWIdlb5lojsVa2ybz8ns7kUr17zM-7Wp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX/FnKOqAtN/FU
 nXmIVBSpxDmvRyP9dY4sACpphhhHmEa4u8heR4wZ0WEOCPKVSWo4ArSBdbV4fhBbVWPN/YcMN/+
 w1MR9QL4QDij9ixOZ62/UEVA28hBGCNfDgT2aLzgTFEjw6Nyxo7iAXU8MB+MaRiro0xe1N/MZ3A
 +yvLdP/4TDaupE2uys5QEHXaBTGBvVlovWKyNln4k9U+6zQ1L/Zh1+xIUnaqXHYhw4cxlRPO/mL
 vassZGBnISoyteAjxOX1iBhrXO8qPiyZ+MP8n8/nWo9mzY3kv/OwqAEZuzXsuLPDx58obF9mmes
 7I7Rgx0PVj+vL7shw/qruj7pqjuJtq3zjU8awShyaW2Av17UFszjImKPbbuke6fYb8baurH+99O
 WgcKoDcC+izhbF/VGSSSXMGeloYH19TmI/hDFOBTnWJOoxDgAVzTm+3k1gZfXMNEruUdSDLB3S0
 NHonyL7+QS56Me6P0XA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX9jIylkCIq4T5
 yN9VzA/Zx40xI+/43muCxaPaCGu0Iv02CZpS263Ht2r6FbMMYyn9hNk4U3Qk03XdHCr3JBXfm5Z
 vXlL4QwYAsep6PrppxFHpj/rWSJHj60=
X-Proofpoint-GUID: IWIdlb5lojsVa2ybz8ns7kUr17zM-7Wp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
requires the CX corner at nominal or above while operating. Set
use_rpm so the common probe attaches the power domain described on
the clock controller node and the GDSCs register as its subdomains,
letting the genpd core propagate consumer performance-state votes up
to CX.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8974.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-msm8974.c b/drivers/clk/qcom/gcc-msm8974.c
index 92ad35cfb75e..8f2a0514efcc 100644
--- a/drivers/clk/qcom/gcc-msm8974.c
+++ b/drivers/clk/qcom/gcc-msm8974.c
@@ -2830,6 +2830,7 @@ static const struct regmap_config gcc_msm8974_regmap_config = {
 
 static const struct qcom_cc_desc gcc_msm8974_desc = {
 	.config = &gcc_msm8974_regmap_config,
+	.use_rpm = true,
 	.clks = gcc_msm8974_clocks,
 	.num_clks = ARRAY_SIZE(gcc_msm8974_clocks),
 	.resets = gcc_msm8974_resets,

-- 
2.47.3

