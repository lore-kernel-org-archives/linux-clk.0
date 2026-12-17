Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514553;
	b=B6WZZbBv01xNIVD8lFog7fbgK828K/bB0V3NSY7goArZF57Lnp+zWl1jlfspRN4/lB5d
	 aN5JcrY6R5qasBwREsNk/CTq2UnjyRE/bg40xB3WnrwI5goUJlOCFUc5iyVKpvG9kyNAT
	 3FQi/hXm+viXNn0N80A6ZKdvoMX4fVyZpIYq9vgQo+g8zG0r5A+WbF3ByuneXOyLB+Hl5
	 MN4vMZ9QnZfWyOXc+bD0rlL43TOMj7kiQ5fh+1L3mzaIYzubv/tXwFkS9RfmMAe1sqTHB
	 bg9RPYWeSSy4Xt2YSrFXDbDqGqyUgjEnHcZ4hEDUuW9BaON+Vo1Bv/PL9WinH4uQarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
	b=l/5mgw7KOkfLD5BO5n+ZYodQvaatLvQCPHLaxDEmPXy7EHJHEk/dCf7C0c7XvkgCxFMH
	 ecbhrGzLMk1vUuNPmaufdk3aYdB/21dpDXCacqFfcRd8QiPM7NoT8gVZJXfoSAkTDc2Yd
	 TLdH6Pw70isvyCZ+2vlT3WPf8fmYmb1NujvGVJGNyZlEzaNqTwPHLV/xfwQkpZrh2Cpws
	 eYFsEbnwmvSyPOf5MT5qSKlNWrfNg525l+tbKV5QXrRJVJXTiZcPD4bi9RQ/44lLmUOHp
	 irA4nX+17ufUaK6gnTrsqYZ+xa/reg861xJyOpoaGrs1lJaCVaDULLKfkBhZc+IYypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23345606A681
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23345606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWsh3289461
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=; b=pkGFdz3F2110x52s
	xSnKYonxoisvyb8M5PClAF2d6P1SMP8HNPNsfm2rkZXrA2ARGRrVq/5SxftyoFCm
	P92fsY4umXOLHpBoqlH/tvOpLpHTNjl+VdtywjJzVVmvEtIUInPRrMVQsjxCDEyV
	6Bkkf3rQXoqne5b53vxqLOd7Z2kmJxV5zSBX1iVm02YsxgSNrA0IpJi/XzeKpq+E
	fmrniLMD5m+6KKYx6q0ia+EK2y8G6irfXXdg/96eesbLkCabz1JLtqsAmJRXtz3y
	RDOGVqmSeHjw/+Qk8dnGLSxlKhUr1QKKn79Z2EVAwmn++1GbYvvsp5SQSuZF+UJx
	3gmWZA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhdkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so156005085a.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514551; x=1798119351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=hf2ST3i6Gd7rPcz3xk3TVKwMsbDqdfbvf57tDDeLbYSWJn13OenblEUfahrcn05Eh/
         rCh22JgS9+d838/yBB2lhsGdSiwSu8iwA4yhJn2tyrCVQcvW8GVkad4DV32GxL2+BXq4
         ySe60aT2YuvpgzYTGWE+cbOg2ZUThNixx6/qWMhUKMXaJKtXs8RlH9Ba5PXTDTULtd1S
         tPiRkExYNs+6zDLEtZ5w6DttTmPnWq+ShMIYRktKZLI2XVg1Wgj13Xl5dvM0zz7DpM14
         jiWRRtlActoatVD2TL5hBzh0rZVUVrAJhmDGEChw2zPC+FB2nz77j1PG4fy//s7us+xL
         1IQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514551; x=1798119351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=sdSNnHpst8yN5RKskNGKXBFb85xMtL45wvsQIusHwYznQCIoSdHoniCrIfkiWgnKni
         LesbNkIiiCO6TWOTDeIAtT1xMYjLYV4W9vmgf7UWlMYb+p/gKC5ktdapLK/RqhWEykFw
         Qcaex4gbxCKxtTKKkkLEDEa0P7RlPcv1o6H1VHcJvjri2RJoPkDPOGHx7LXmE84xEVJU
         ag36ukBMQMq4etYzYwERxMTIasPfMHCbp7Z0xcod6T2HWqXb/Rlh1d3r5heoYfz61Sbz
         YY3Goxy7wFLytVzy/5HGjaxEdzeLk/WWHe5CXgy1tvOEe52v/nRQZC28C+boAbshdjZo
         DALg==
X-Forwarded-Encrypted: i=1; AL+hErFirMUzEiVGozMa7WMeQ248Tqj/eAXna8sVgBtyYKIIRRcJXZtkHP5FDFyCg6xMmv58QE4cHv93BYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2UYUws2SPj3FCDIKSbh2hyBGFTxnxjM7hCG6vUsE+1/p/lb/W
	rrXz4j47HQcW4VH2IARUiZHg1WGhTHp4HHAqD22JeK3WWBmaNRCDQ+dZH07KntDGBrPIsYsC6GM
	z8PEAcfYXqTSyK534a4sd+uFAV/70Pu/zEZQvIzupa89mc7Wo2aQJc8m4G/AcAhU=
X-Gm-Gg: AZFdTZdp+dxLeJTzpgy2QrfPsitlgf8OUbiYMHFZq0bxfzVGq30KG0OvNOV5Mt7eL57
	1GSFFsR+wPezbbGQg0/RXa3WfjOenaW8JLujJXd0hZQhbOnybxVciqS3uZYo7vUzdpkIHeJq/6A
	qdK4tJBBM90c6upBsgRvAK8mAOEyrva2ua7od+x27xMdl8o3fKE6VVn2dt/ixPX1LohXRLdOHqw
	8fObZL0ohfSPXNbEIAUT9GZX8/el30FdeCmcbEarRfe5cRhuzwfpOBt+GubSDf5ho+Lbfw+ZcT+
	KBjkYWKt/WLZtPaBSWD0BdZmwoRkqBYZHgs5Z/Azl0oWZaW03WbRMOqpXxuRt4HNOVLGhbsEe++
	cINzC3LNhreUEoZow2E97KrrUWtrmwshky/V1u6+aCZGkdVHlXY1D/2ACe5Z5blay7YbSb3iToW
	k9QKLJZGqabB6uYbFYa+uC6RHUJ/Rw3e4Us8DJeeiR1vUm3ESKf5FZnRAZG1yJMNaudWoPJVKb
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314444685a.27.1797514551219;
        Thu, 17 Dec 2026 05:35:51 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314435685a.27.1797514550538;
        Thu, 17 Dec 2026 05:35:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:23 +0200
Subject: [PATCH 2/7] media: venus: add a bandwidth table for MSM8996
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
Message-Id: <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EbEcB4kTFc0wOuyokgGOLnRqMTW5TKQDnD/ye5W4r/c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UuTOmEN2LHB4gV51vJOPttAgp2SaUeAxgQ9
 4kGR9mTcXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1V6ZB/9L7R2qPI9v78fFb/xFtgvVc2JGdaxu5vu0w+GF2pHB2dphSdOs7wXl5wp9z96RALdq0fi
 fRaYxyw0af59JTVDC3uwGg+fcKKUhr1HztGvS9UvY6WK0LZ4V4CksmrQisU0GRB07TPG6q50IHX
 LOAtCTZdRVX5Iw2EhMIE6nY4B3UYSe9iZ609HPjXp6g0NCl8ugL5oHPrbZRBXqW4yqGalDuwAGR
 O+ZYzg6znPdLTT8YpBJdDLXQznIHFcbK3/NpHHRQSMPOrDO3B0+Nttz6u4bsBlkr2FhrM+p9RrA
 cUL1I4eBpfeVjfKAwgIqypOI7ttirx2ER8NAJOkmiDzkYHIV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e538 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=SgI9Mf51cyG_VQ7WTz0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1807t1ZFTzh5
 j06gjD/LlB7uPoNxe9MqbWcC0ZMZHtEHsnjBUff2BuqVf/JkBybuDuTovVm1itA8sAuIciACioK
 clYJsc5j7SSIPKVhxopyY1p3KIIv8AQ=
X-Proofpoint-ORIG-GUID: Y30lX-aOzraKA1W8e98PvgfnHnkfhX_g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2AFQMGoS+QTh
 9grsX34woJO4ZfdcsNuCkLhoYt83gti2CmPcXNmiZHzuzZUF6BJVDGI3eX0JMatrPx7MOfh7uZE
 vg7yA86ffhJ0LQ/+1hFd7uJaDIGVHFtGdmhc3jZeXM0wg6+AbvkEB1h5yC86AjzkBx7a7JCd8ot
 rOq6LNwLKE2BPDM7wH50XruHqahcx9GbqaWK9m4osIqnA2xo2d6Ueodty7mf5nSASWLxtqLpyN8
 FozXU9C85DBx+2Z/twmOJT6aB+C+mhHJEtzKdTcfdVY2ZzvIwJ4hjWuivUYu8VRdufrAa6ZzIxy
 0Gbh4/iR7ULGsKVehi/+yQ4BINMX0Ayfm96e39lj1giToS7VyolK6C/eeXkotXf6LPDnfZKMqrA
 omGL/QfLmA//bWPE2YlFIoavzBDQUuieGGRXVZu2O+HeBBYkqUMRpd275CS9rhnVw/zzW1XwLQU
 Q4Vuo7C1WBRytg8agkw==
X-Proofpoint-GUID: Y30lX-aOzraKA1W8e98PvgfnHnkfhX_g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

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
of the existing sdm845 table to within 2%.

No encoder table is added: the governor's encoder model does not produce
usable numbers at 4K with the VMEM size set to zero, and an absent table
leaves encoding exactly as it behaves today.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..ea2de71ebf8f 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
 	{  108000,  75000000 },	/* 720p @ 30 */
 };
 
+static const struct bw_tbl msm8996_bw_table_dec[] = {
+	{ 2073600, 5368000, 0, 6845000, 0 },	/* 4096x2160@60 */
+	{ 1036800, 2711000, 0, 3450000, 0 },	/* 4096x2160@30 */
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

