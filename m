Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210901;
	b=bA/seVVScvk2ktLHV87CMLf/cf5gU/UE6KhY45E+PtsxUNZZ0MVBOYZs98wYzfcrmTx6
	 RfQWiCj32Hj57ABX4NVQlJvlPa8Ko+E9F+5ioqeqXZTTEbfZdOpJusBaAh9gFR+iCb+2s
	 bHMCWTxs5wvPkLipJBUS8yvTuvGxJHBGDbKtAdbAzaG+3U1iyic7PQKlMMly/yLFgPQnL
	 XyfZXahkXP9myqipSqS9Tn5dTEiUzmiqTEEeaY96nCQyWqqD033PVmZOjMR1nZVDG0sCR
	 XViGu6Jx+fXzJl4YXLGOLeL2eVNvq38Yn0yDNqkUQ2/sG2rbhJAvkEUFilHhOS+yGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
	b=MglsQ7Xscus6N0LXmqTlzjBeabXZ5Tu5KTHkUgiqpssOo923N/JVEOrzmmRky2sNEUgg
	 5DVYtP+PYpAtkEfVcRLldSPJNzxzNbkCrFrRvtgKAwd+OFAlPf4zAeYeLnFel7yBOPs6P
	 Mdgtb06RI+tYpSWAX00CgUFIKC3vK2QMijWPURy9bgDmj9sKi+fPCtmXUg2zDLeOv5Hg3
	 iwmsaDQ+58DBY5jL8TORO5S+ZPkTmSZboMhI7vq5Nzm5JDj4i3D92PYrOX+crdsH8EU3m
	 4Q4RnAb2HMSZdnFQweayw4cecdyjstbsSQHdboGY1nuVPzeFXFDT7mrYNua12IgFLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqVxZ5J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367B160A2610
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367B160A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqVxZ5J
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dSv848594
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 11:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=; b=HB6dluvUFHy3sj6d
	qfvi+YvORm3UfeEVc1V06h0CqcZeSccaSji8u3QCwmpMFr2IJAPq+B5HZf2hjVWw
	XY+El4tB4yTCoWl/SifWvr7TNEYrSxcIse1Ig0/8EWgn3dPVYwxAHFAu4G5Alrce
	Gvhs53Bk2yPYHNxFsuj0TqleOapjxn1jPNwBubqjluKmD1sdCq1JSQX8/BPdwbZa
	derzaH879pquJvVcWVwZKwppNhWVyMtMbUn2JO103t87Ua9q9asdf8xtaPxWu1ZA
	4dfIUTth7hrcW4VYZETRDbYSTL7fqQTUeu8HXupG3hUx381hCbIZ5kuTuCG6i1LP
	PqvKQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430398-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so1876345885a.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 03:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210899; x=1796815699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=ZUqVxZ5J3Rdhmt8J+qBL3OB8lQ4PgGp9rvjVZW+6nZfM8d7HRK1azo1Jn7doTHJyjm
         1KCdBqjT3LJaqgvOfZCUimSe6NvIxdDw8nKqkHKZGrywn/rIMZvyW2EGW8jA4dX3E5jR
         B6bslrxYY/u7/BHBmy218mJmz7nsLwC0DlKzdw1fQItuqhalYYp/UWsz+mFfylkqIbxJ
         Aq0f3q8jzrjx8/bJvq+i9I2+9/G5d++IwWzt4VdiOXfFt8NCbl/Dtn6F0XWIb2jBXe6A
         wyYdd7hZSvfLer2jEg/7S3Xu0tJcRb0NgUYI7/dFXBdCCh8EIhmHHtrRJfI1pidW0fJl
         j9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210899; x=1796815699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=FQY8kDhJIBboliHNFt5kARdSEl109khr3J3GUDaIM7O4bmU+dKTJ26zf3khSCzeOb8
         FfqHrd16n8jFbgyUjWtyQY3DIKQ6cJBqEudcehHHWh+PajJooSf2dz9Pc5zMCFvLCaNi
         XFgVl7QJ63eS9GXO6eoEOMbcjUEA6TV560pUw8Ay13th6uSdLnc2xIFdIAnZahJa/W5h
         j+c3/BCFmWPuNmN33s0FfTyc84yz5JbeGY5ppGkWKWutDkyN1skCfEFs+jzb0AxLKQx7
         Mf8btIRVJ7k+Ot+r5VuoWWKQYbSxO1oTI+OLTpCioEdohNTbqPVUkH0QPEJEXms4HcDn
         d9xw==
X-Forwarded-Encrypted: i=1; AL+hErH6aaepPtmp7WJwOsqyT0/frNoV9/6RKuF73wvaIYUU2zouLl3ZVaDpssGwL1VwC6edADPYsbicC7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/udCLqZmnYa/qOibnUtOipOnSdeRAgkqGxx5mSlc85L1ZPOPOB
	Iv2Mfo7kjxBrCbyuJINpkD49UFoDq0dC3+SwsGANR/ygbz/JC7VIdO9aN1zqr6bfR8rmCcsDTVA
	xVJIFxhHxasG5SAGFoeGCW5tSAYiIT4WwYnMMu+kByzmqlYh+f7UrSPkRhskjnvQ=
X-Gm-Gg: AZFdTZea9UER0sg4DGZG/AI3XpW/1Gj3/ttUUBagVKAZ0+hfOV859jwa6USGH4ojfBN
	rLaQz1JsrDUTP479eErZ70i3n9LC6WthKQns+YoLvVV2tlr4mkA8zEGFbhk9D36Ky55Kjn3CFK1
	4eEMslzYIn1HNdwGl7ydGXgB9/gNPL1snV6IG23ZpmKqJwWCtwtVaGcN8kFxpn/kNi4qFWMbc8U
	1p+kHRCCFkJs6qrMVE5xqmKtsokdzmsMfGiJ5VmEz+GBdmwKefV9g5ld6q9ohqbBhT9dWdBk6XK
	KXfCNOHSCvq+iEZ9usBen7II2GxRlKGMns9aO79r00P4fz1yw7VcNeylAEmQ7ve1PXP7jsFNv78
	HNGW2UYcThtL1736r/q5c/U/4prYHBSCrvVijLH8sH46seDPhVfFWLCgkZ5u+mK+jHf1ZoNDFnX
	JzjjryryXG+OKsJFcuab3V1M1MkrlZ5mUVde9LabXoIpWeOandttVI8MKlYXiEynU=
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338170085a.4.1796210899531;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338166485a.4.1796210899079;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:08 +0100
Subject: [PATCH v2 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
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
Message-Id: <20261202-seca-clocks-v2-6-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1283;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ktpfVOaZx90cx6/1ZSp0PnGrGIutSV3sNnVkWmfb/ZY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFdUj4BGH4W3PDoVg5GpvnZgHEyo6SyySyg
 Mf13wa5TMqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w+rGD/9z1SkBSe3UDDqnGL8MkeMFwy5uxWeaCHWvEy1qqPK6aiYlI9ooENkeEUudhs/DY5i7FRl
 jbi9Qsk1hRjW8RqU/VDjUc60bwHX5FKwzUpkmxwJNyQBqBjz18Zu+iRWcb0KeeE3qhM4XravwCA
 yywxlIUZMvfhfxv8OcTf5OQ8eP+QYjWW5TA2uU5f/cDsxWmvsPOs8C/1EH6f89WGI3xdL73UbMU
 AzLKb2KeqguWSjDvNiubFWyEJBvdTOE9gBJU0ET9rfyva3QIFikFLNV6GTgfLcfK3oW4fVmGaG+
 kXe+CDjhmBzH5x0BYv9PR3IOxfvw/aznN/J3Sr24oPcgTqiv93HMiYO6AN8FFwlgLg7z0xfgmUn
 ULT7UVrYwm+IdWNiCFKn6Hvxx5oWMMaHG+vtP1OO+GtyCCJmh8QG9FaYYBu8iU4bOk1D9xS7s5Z
 9PjVEsgrESdbqe0fTd8ohrWb5zlBygLWXdNgXXNuwYhnmjyoIFUYF2FNck2uonR9rcRlKe19SA1
 55ZJxyOM66ddhy05IrPhJu/rksAlhXH3Y/rVqGj5NeCw94SwhUtbpBIws/RPtvd2rniG6o8qi99
 4L6Nk2sBROTUyBbGaZ303EBGuWlvKBK7kBOlgpZSBEFVb+z7sciaoH+2BI4EEjKSx8zbJXgk1UH
 O4FnWL6tFPHMboA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXwkU9Zmq2eEIz
 Y/LhBQNnJlHmDYupoR839KP/IXBmUnnZwDfssMnCvPoF/tYeb4ytE8tl1BjgoBpa8b0htGMvGJJ
 ENBeaV+rRm1sgtyec8ePgw/Q9GNfbNxoKFh75tNJXDLR8fhnb8jI48nOjqQtxrvuqI7/WlkxVN+
 PQUnv/BP4OXrehZeCEh6u8DLdDOhPEXUuFSRZvsrfGju4WGcV3A8Fv7I/N6gkxI+H26VNy+Xg0S
 skUvrItf8IjWVvTHcbIEqQwxXt4PFJg0UKR2PnddbFUBVYv96ULatIeMzy33pyQQ8H0hm8P7irE
 FINAXDEGlHIOqgb38X5cSsSAuO2v+Nhh9H15czteBzw/HhWXi3rSBPos4zYIWWdoAP9Pl2bDo01
 ndCZglv4z2dT+9b5TdgCsUZb002uut6FABdFmFw/kyQlcQMvTJ60om9+PcfirbekRHi/y61j/qQ
 vZkhVak9jUDxyv4lU5A==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b1000d4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=V6RR-oeNsIA4BCxb7ZsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX5VpI0xNoj3ny
 2DNfT8wLAXMNNiCdT79UFogflSNH1Omc68N2CvE2hEaTING+1UidtqaPJ5o415AL8faj/pmQLvC
 2ukKgEY87mlUGERplQaKpxC+yxuvrHQ=
X-Proofpoint-GUID: D70c9dk--l0gzJ2EttIVUeqPufEPoRDL
X-Proofpoint-ORIG-GUID: D70c9dk--l0gzJ2EttIVUeqPufEPoRDL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020045

Add the RPMh clocks present on the Qualcomm Seca SoC. The clocks are the
same as on Nord so just reuse the existing structure.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-rpmh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
index 68640e5904a6484a37d48124f9d253d15c9602e7..75abd519f9e7a06da64cff5b13a5e8e890122ca3 100644
--- a/drivers/clk/qcom/clk-rpmh.c
+++ b/drivers/clk/qcom/clk-rpmh.c
@@ -1155,6 +1155,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
 	{ .compatible = "qcom,sdx55-rpmh-clk",  .data = &clk_rpmh_sdx55},
 	{ .compatible = "qcom,sdx65-rpmh-clk",  .data = &clk_rpmh_sdx65},
 	{ .compatible = "qcom,sdx75-rpmh-clk",  .data = &clk_rpmh_sdx75},
+	{ .compatible = "qcom,seca-rpmh-clk", .data = &clk_rpmh_nord},
 	{ .compatible = "qcom,sm4450-rpmh-clk", .data = &clk_rpmh_sm4450},
 	{ .compatible = "qcom,sm6350-rpmh-clk", .data = &clk_rpmh_sm6350},
 	{ .compatible = "qcom,sm7250-rpmh-clk", .data = &clk_rpmh_sm7250},

-- 
2.47.3

