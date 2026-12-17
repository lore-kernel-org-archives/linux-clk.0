Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514557;
	b=QsaqC+qlNtoRNez3uaMt5s9+Bc/ekbsCYHCrHUJxzlm5YOAbgOMG8tsBZ4ST8WZ10Z84
	 jUBLGYDiWGsF/+4H2xl8mQrPbU4k++YXr4U8GnLLzIMbHTibRXsmywDR657U0swcq+2rq
	 TTYb6YK9H7zwkftf3UuaMzMHL0XEXIAqdr3pyIOJ/Q1iY91DSl0dybWwC4L/RZAzo8TBZ
	 7jLXS3+Ou/WVD2QnUMRvsP5QXuHDM7qJ+JkySdsTpkSm0I0zPo+Z9wh9UsoD7dJUIw5j8
	 3Jog7d5KDKhyg71ho6LcDVEYjmFrVrf2Owdoof6XuZl/I0FEdDCKhZ59qj0YeCRxVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
	b=ACk0xvogr8PCdSL7QlUh+jHCt4PBBlrtz5b4YmWQndyy2RsqCetPC8hjENd9rMIIRE4J
	 WiS/v8isxzGwtMmgFFH2qEvSOeLtF1jsNpY06vaf92IhEAsnMd++NMDbovtaL/OMl8QZi
	 tevgkmGIxWjIJVfgpOZDXeCzGEAMX845SC992XM1epFcPogd8Kky0WEyt7kAxEcXNWBP5
	 qkGyMakW4hZlmKo7KhD8eIo/6WjxECrCfnyQx4ByM6Z8dgz7OIrneB505bB8/LEsxBSRY
	 iOxCb6ZK37ERv40gbYRtKgwOQBCddMJsMPySsFlnnLumPn3XNfi9tpckYIsupxDz1wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D43E606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D43E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQToh2375799
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=; b=PQ8rTjhNxbjWJ2o/
	SQ+An0AOCB5rbQSgJqLNa+bIX4DeCK1CCZXdOm80Yzq02j/5gU2OJV1nofdxO//p
	sLHWF4hL28h3+a7cEU1AZ8H24imYW3XhhSCv0zhRkUMbAaxQQvn6KEVSCj6dV4y8
	BCLsB7esD1UFBMbYwF/07QkurLrihJkQpHTFSMASioOYmc/SAwe6RhTsiTNPZSUJ
	aIQVq+t5f4WALwPmJJFyISKdq8PZ3TBlZJANcXOnkti81WWE+jxID6SqU6biW/Az
	kkgfrzKz9frnCz9WZXhezV38BK9kpDMxnBcqRJ/iwWGPohDkQfsXDjEB3dlvjohT
	4AfJpQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cju5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso187803985a.2
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514554; x=1798119354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=RLFb5M1UK1PszE5/LIzau6Wsz38/fCGjc/d2rVR8Sj73b6POnW1vnkKEXtUrMZzcOR
         RitQoedMBh6U1xFJPmnnN0IeMcZtwVP4ycOjrhpm84dro9yWgeT8i+FlhI69cjtxfxSo
         tcNt/gG/OMPbG03DcscrFQBKSgGFofGqGf+cqUfQVWr05+gyLfGHzA0Hw8O3C1+m0d14
         h07Ou34C036CloyytT6y7hXzTBp1NUHxjkzUL6U3uCXctY55vBpgapycti6l3CImFftc
         Nl1angP+G1cvt2Ukv9rgm1K8XK1oFBkZK8kZmRIPTdaLR5qHx5GrwA0aVXDeyHXCYcIp
         A9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514554; x=1798119354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=w/goPtHG6zmY3z6n01Irnt8/eGZWPePZQjYebDRzntv2lftqQJx1o2dmr1V+Bmiwxh
         PTg1AD2O6zW4mgld+Ibjpm/uyw06fgMI6dhJm6iDjgLpy3sGtPEfX9aghJGxK0pRJAQV
         4UqbAEWBybD4a3A51aI2e2HCp3ig2PtFmSmXzD2AkCZegcY+tLGyQ2EDhjz8Kyikee5c
         dFH3PS9XvNdHUuFNmDvgYU4VLUkZZFKiAAl0I3cjWSHVv2m3kXqwoaxzLLd+ciyp5LIA
         YsPeOreOB2u6UlRsT8UbtudkJTXO/mtHW/6rZ4hkyU2m2TVEXv02vhPqdDFWF9NQ96ID
         rFMA==
X-Forwarded-Encrypted: i=1; AL+hErG1rY5B0EEASb5rhJkVxRaBoG15cN5bOgQBWeoc5MqCrRu/esnYXwdEdLM5xdzKq/13x0xTOIwdlNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWy/L9mBJYXfbuvbJ+8IXK8Kkzgy5w+XXZUHELLVUhegJ2cwAg
	O6lmv+IE7v/vkFENg6NJP3g5EirnpAlHk6Os6OeGZspQo64t6DF6BuCrh6pja2cVfJZVzSdqKCh
	C5rh2AMqMSaDiS8RQQbICAB5qNh77bEyRH2TKcIzj0S0vkVmgsnTSLObZuUFLXKk=
X-Gm-Gg: AZFdTZfc6ga7GX3G+5LR5T2CtPXUcl0OyMERgrreeglUZzzmALa6Y0moMEAN+bqbD4b
	epfPK38UXMjOueD7dqH+p0F4M78G3dX8wussd8/51SD+tnT7BLyx2r8jNC5rmlOMkrVweJ8Pixr
	6Ls1UVlpPjoUfy6ht8L0YG9PGw43HGmJKluWo445PIBJdvY11Mzu0ZD9su2XP66vDIlSJ5+typw
	SyQW8eu0bUAD+J+zig6kS/7Z3E6mdDImvuEhvfuANcYnc/8Sakns5SZtU8BPcGdxKoSRKOBkCfe
	TJ3eLZN8tKyXFDSEr+iCjCymVdY87MQ6uLnrljgtlnbPjZf6MU4MPQD2MIm34g0/Wuyfgriuo/o
	s5zJiL5ltasMOZe30NVfyscTty+kyd8c0kvGoKT00vZZT+VwofpxWh6mAHDgn4rUFDvLNVrMz7i
	6ioR/TmG11Hh5BR/+qBXg/FtcgaZ7i+7z8oIQZYEk1qQBb/aNv+X/VEQL7oaxu5pry3y6U4fbT
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315522885a.23.1797514554212;
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315517685a.23.1797514553732;
        Thu, 17 Dec 2026 05:35:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:24 +0200
Subject: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1676;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NZLzug1AtdiWzmA+gc6jcl+TbIlN/C7C/+IYeSVHRtI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uurg+zEFE6Pettwgp8FidImxkmnHaP7iogM
 Tf5ZdcyMU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1S/ZCACqPAJOBhLu6gaGCG4owJKbHdb2bbvFmWFJ4PXsFsjyoH2Hbqb5OZupd/hbVPxCRd9udx7
 jLO3Mx2Af8HrmEei93g/24xDCJQvpYyFpCU6ssh/Hn9tSx97nvRD2eN/6813dhoWdEOWAZtO7a6
 /0v/sOneSPKgYlHMxgy4OK4sNuJT2Ro9w/oW3ORDon2vlZpJxNosPI5M08HP3YDTlHFrQIQB5eZ
 oQ2dwXstttjgcfLaEO75+AtUOZYMOnc7ePW4vIHLHN36EBTd6EIgBmtgtt4DT1e9EmGNA0TaiOa
 Is8BUVxae8NX56QYeurJ4OtYHWUHlS1R9h00NU05ujQ7Cutl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzC49VBUJBztw
 xu5hkuVFCea1pj83wFwhFCOz9tYCjIg0B0uDeS6xJoGmjIbaMnRHUtdewBhvvw42dxvzZDjMFbA
 WlCBjdKs4Id7dNA3QNjpDh7UH0RiIwc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX62BN9L739bvA
 fNk2n3pcsMSOHVUf44JTPERkmTdUsPZZ1YSW3Ehbya6SF2Z3lzxgMDi3R/SNy0UoTGc7nYZPsLg
 nBHfFt45xVHoNBKRHgj2HP0s0wfJC2HR8qd5ZAclqlfI4HjVrad8pM0ipBO5hhCjoegeDhvvUHg
 8U0VAGlNg4ePmnwY+UOoK31T5eqxlaN6RbYhWLTnzX+mBHnZCeKjH5uzIQ5sIN6c66TBgr39ZwR
 HMX3YWgeYk1Ya/lx8A+bE0FHesFIhqgBf5PLSJ1tolmPWJpoUjx4U/Y4SYoQ5m/Sf+1yGs7aima
 C9u+Ea+7aV2nddRs5smx/exna4d7zf2+dUjFOT16TQbBQCeEwO1+W0q+B01dMbguY0UBhxT/PU6
 okoiNPV+aUTBfvsk7YugKzqdsP8rzwG6tNKrfh/cwbgfIpgAz8WTXCIxIF+d4eQJYFUqkvyVptk
 VoDBd+DFEmffLzypb4w==
X-Proofpoint-ORIG-GUID: -M59LmDtYVOKx4Vl0JnHP6MlHBhoWirT
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e53b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: -M59LmDtYVOKx4Vl0JnHP6MlHBhoWirT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
devm_pm_opp_set_clkname(), so the OPP table stays empty and
dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
clock is taken up to 520 MHz for 4K without anything asking for the
corner that rate needs, and every genpd in the chain reports a
performance state of 0.

Consume an operating-points-v2 table in core_get_v1() so the OPP core can
translate the requested core clock rate into a performance state.  With
the MMSS clock controller made a consumer of the CX rail in the device
tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
a performance state requested on the venus device propagates
VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
MMSS at all.

-ENODEV is tolerated so that platforms without an OPP table in the device
tree keep working unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..9e1b10063fbb 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -343,6 +343,10 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV)
+		return ret;
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 

-- 
2.47.3

