Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952716;
	b=FBrP3thI9PscOm9MiyOuArzQJznjVNH/NfZ8xjRswMmLIDONOmKOgglm2QK+4y77lCzl
	 56t1onx0Cj3nJRHwXJWjRlWJePDjx+2NF8HWwNlrRMMU7vMy41cqlrGV1yBrTctGR8Oyy
	 CNesOt+Nnha5ugDfluS4Ao9I7w0wlrX13oJERBZ+sJsqyqMc2W9mgqryByCmzCc/3eXOh
	 XRvFidRU8sR2BeECyd5hYo2HYt1BPY465bpHEHQIcdnSwrY2bYj9VmU+HzV8Imt2Q3GWw
	 f0YWlCE3owpDk0BbRMGDqcUwnKyvbPr79oyv/P3Rz5A5JSaecUH47IpmzBTv/9Ge+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
	b=T/u02DR1O6HWOTlFRXp0uYGFw1U/uV7DyR3ziXKaSb7QMbqyjIBFjQm16Cu1r47yi93S
	 ulSKo2fEeFcmGQtbpgDSh4BBIPNrT3fGGOyptsWh/VxbLfR8VEnN/drD/1evaeUuEKwq6
	 nKGwlOUu38ldHg5DaLNVeSUu9v8hC+Q9v0Opoxd8ktqXY9iqdi1ttdyuAIMP/f5An99CP
	 f0apTupMJXuZXKe05pGQG9jsVECHgsRySA45Dm1A1VfFN+9WJs1r3YuXNKrrRGcsYSIxs
	 ha5XQyxG8xEMG9sPd+4Y866uv7wL/hPbceAk5/v2DsUnlhj0uDHhiJCMPoEFofXkC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2EG5SyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0JWDsqW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18D606A33E
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2EG5SyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0JWDsqW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6v9I2820379
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=; b=M2EG5SySul+/X4m1
	6m6fMzchgKBfSejTiKD4nuhMJLEaMEBTdthOnyZBKqmTxEjiJT7zne4G8Hh1TqAN
	ZmizodMltk56LS5rAHOsTDn323KWnjq9oCHDqwSTps82Dch1TmyQD2Pq3yWcDt9z
	mGPpQd+Df1sjP39MOe7QILX3id2JJXFTwAZD5cW9e9VQCfHxyPoZ4TD3qfBxeOkZ
	kPj0SynTL2FAHVocW5VwMDusbRZuFmsJfkykgB2mTlPyRMC7/HFLEmv4KEEUiYTp
	d/r8BPXpAAMalxGUnCiatukBOFCvAsDMCGSvbxRCl1rpTpEz/U69uoJAIQkoLVOk
	w54Rug==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj01hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-954738da39bso144169985a.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952714; x=1798557514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=D0JWDsqWl75BbAy05p/Tfz8nrAG+e1ia/absF3ZovV8Mxacw2PCh80OZQdp/ps8nzJ
         qB4myelfAXedCz8w72Q8FHDipde9zkaD8OKNcZ4r/RSMPWrFCvRmdJGAiXHk0CPwdTjc
         spTSCsVG5F2xRPB0/Ri8+oP1oIKQ5wy3/hNSdIMqOdelfp2iVYm9w2fJY3r1cOAfBdbs
         SYb1B8khAktJYaGN+Epi7MdBTP2ahYFlYVQiM74kbMTguyUNAv0Jw23yx9NurfR5WAKc
         XNWsbtyVJ0pBKzT5h2vSWaTwAd8K/BW4iV1uLT+PaNY/9+awdUd34k4sXsV/GY6/On4l
         UhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952714; x=1798557514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=ZsUoyrOvrQqK4SYAGIChuigjUjxFcCT7S+XYkHXf2Eq9/1Y24E6NUcL5XSMOPCBZzQ
         bto27Kd5JPwrOy4Eii0Pzxfoi4ljhTFtOPJIstez8zH5qAnFngqRULZ4m4TUJ+jWbjzI
         ohwDTrNBJLQ4LGxPIwwspanaGqRFIzOH1NqFAb1wgjsqg9r3KCvZzZBKfzbb4ElKBN+w
         5QnWkP3V/yD70Di8z/YjVeeCetHgPX3YcFFnMtqKmjaIX8Ir61UPvXumuxYhK3UzCe4A
         Mujl+5sN/wRhkMtpCKRjgnAulx9AqXOR9XUypudrS1tGehcwpSBfDugh+m+nZvD3UFkD
         9pYg==
X-Forwarded-Encrypted: i=1; AL+hErGPfJx3nze2UKXRptOvAyFBxOj1ZjnyBxG5qqtXQb8reBCOI6sk5XWs9fTwoyYSE1OvUY3r0CHvNEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvlW9LctMC0WrALufk1fvC82ghOYAYorSba/LSZGxl/SmBIctb
	jhsn7EHcyUFGqTuEWK0tHRIGLniRBSNNnbvoxp+ov9Z0psezun1UIhbWGUbw+CZGI211SsRFirE
	tOlgJXF/5hyxgxubsUWEGm8BFrSldLj0h333fN7SQpEmrCiMRMQHyD5Yq2mhHNwo=
X-Gm-Gg: AZFdTZcS7ZrUDElKADC17k2DIrhvrwQGY4fNqUMUGUZtMStWcxJl1BILSgYdHhECN0i
	VRl2U0kOA9IAAKgrkF3nilVAZxZ9wy13KS8GiuC8dagv8bqrU3PV7WkoIaRUN9rZXuZ1AjZ/F3x
	l5JX+OgUWRHtoa/vUK52FCl9x3MDqJFiiy3NGZo4zYfEnYWAhzst6fjdFi8GbrOgoMQ+Ff3xOE7
	RcQ3xurKAbHv9i337oUJ0yCN3Q9I4nh9o/O6eM9S5H1vxHYyIm/VDj6V4LKM2qzdvW+XSFj10qo
	spaF1IAjphNUBvdWgKWo4R1Wdf6DsNyMolmBLA4P1xuL91qeqEeS+fRp316QfuQ9X/fNg5Qrm1y
	y0ppTr1HC440NnRbesVK3WIDBXyhzoAvVeNGuRbSsNyLxfVS9X4ZYnofNOW02uMMhEIK74Qg3JZ
	WyX7Tn0A==
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420670785a.58.1797952713873;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420662685a.58.1797952713280;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm251803366b.19.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:14 +0100
Subject: [PATCH v2 2/5] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-2-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3628;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8sppKWlaTvUpT/0eW+LMK70kvaG4ZvlduTVAktGU810=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9uqC2u/r2XCwB/AgZH2g5NWhITQ6LvrUwT
 gZGW3UEUXSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 14d4D/9uoS9ftsZxda0PvyM8sPbnP8nTMezcVZwj/p/6Y56NgegTEb8YQKomgOT47lM0UEJIrjp
 ZcsQ+yndMnCGgW7C9ztnyuff8wk2gNR0knzbG7ETutuGOxNHCpLPcRI6ugUJirD0bP4qy9KFWvx
 MxCqPYQzrwi4AnJBMovi9/vgcKxTAX9lR1byeg7vFcKYJFFD/I8DGNXIG9QIczX5HtUMnwiDZ0s
 VFKnHIRnLOg8b4zZsFoy/3xhqrqbxt12jbWJgaj+zxVvnakynUyUXIK1mKOXJTPrjAmPyfYR6dC
 SuSCsPaoxQe7+FvXDdBSi2mBiF7hDT3Y7yObhNG+lgnOpeHCEGr2x+EGyBKan3xfYWUZQu/0w1P
 rgI2OrD9C7IIjCuu/sasdXHmlZMy2BkTOV3F6rx52OPHybM9+wrKCf63aGaVatrqQARPL5oGsXV
 kzNFyaVcv0kxxZqFq9kom9R8VCKbkcuZ26ECIUqkYUeMIhlqf3R5p9cmHqz5O/AY6J+P+9jUu8L
 BhXv9eA6Ogus2wgqFOALQ8XEJ/sNAjRVX7o+ZOK2gUAsTK9TlghWaKN6ny3CD+SiBGtuiZL/vlQ
 omerzC6y/fTopkcBT25aJE2K632ihGXMR1v6GvQA870kyWKsJo7uQWtXNLai/w+56zeCCFzUZ7q
 8Zn1u831XpjpRkg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=_JpO2rBICvOlndRWXC0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: C_KLIgTx2TQ4FXUJnx_XcRhzoNeV_t52
X-Proofpoint-ORIG-GUID: C_KLIgTx2TQ4FXUJnx_XcRhzoNeV_t52
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX5R+tOGb1VIXo
 gZ3PGKn283S79pofLxppq6UR0KW2/oWm+ewB/C2/OQCsQwUGan9WhKggisbLZfKg1eR/RRsCML7
 o4+Yv3q+oupojCeLcAQSJlrSmI1PCNQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX+teDMUbB83Mm
 zqEeAwdTyWXGlCk1zimlZc3oy5HJMbdtTkhCfG9/8h6xIzcjmGrzhSESdGpCDFOrXgPVcw7pk47
 BXbkr8Uu9jvQdcmQu2puJoayHPnShpRmZgp6V41SizgN3Vcg8Mx2kkmtSEEZmQimNIYGdrzIDqo
 CdbCGMsb3oN1Yhe6v83jL+0rXL+qnpT5di8yL1fuyb78v5lmqHAISm0HTSENv6CFrDshKDbt8oB
 /V70pgmZ2IhDizp7bDAsipAQDO6SoeRu1qtkm/KzjZWtuY/PRgL10V+dPKqZX4EVSXwmM2GwBnr
 Jl42DcI02TE93aW0Fh+YKYtksWzL05RF9aefuCwmc764hbv/C4BReKz4GaReOjHxt7OjTwvTp/2
 2jiCzKuPYMfbNNA5wVRcLD9sswRlPO5iZuJSDUHvjyJiN0ZGycbbAN0EA7xG70Inhwqmr9zoR64
 S+43szp2YFP6syPFfdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7870.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7870.c b/drivers/clk/samsung/clk-exynos7870.c
index fd39ec77804a..e9e979bca557 100644
--- a/drivers/clk/samsung/clk-exynos7870.c
+++ b/drivers/clk/samsung/clk-exynos7870.c
@@ -150,6 +150,15 @@
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR1			0x08c8
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR2			0x08cc
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_MIF			(CLK_MOUT_MIF_CMU_PERI_UART2 + 1)
+#define CLKS_NR_DISPAUD			(CLK_MOUT_DISPAUD_MI2S + 1)
+#define CLKS_NR_FSYS			(CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK + 1)
+#define CLKS_NR_G3D			(CLK_MOUT_G3D_SWITCH_USER + 1)
+#define CLKS_NR_ISP			(CLK_MOUT_ISP_VRA_USER + 1)
+#define CLKS_NR_MFCMSCL			(CLK_MOUT_MFCMSCL_MSCL_USER + 1)
+#define CLKS_NR_PERI			(CLK_GOUT_PERI_WDT_CPUCL1_PCLK + 1)
+
 static const unsigned long mif_clk_regs[] __initconst = {
 	PLL_LOCKTIME_MIF_MEM_PLL,
 	PLL_LOCKTIME_MIF_MEDIA_PLL,
@@ -731,7 +740,7 @@ static const struct samsung_cmu_info mif_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mif_gate_clks),
 	.clk_regs		= mif_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mif_clk_regs),
-	.nr_clk_ids		= MIF_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MIF,
 };
 
 /*
@@ -1009,7 +1018,7 @@ static const struct samsung_cmu_info dispaud_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(dispaud_gate_clks),
 	.clk_regs		= dispaud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(dispaud_clk_regs),
-	.nr_clk_ids		= DISPAUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_DISPAUD,
 };
 
 /*
@@ -1130,7 +1139,7 @@ static const struct samsung_cmu_info fsys_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(fsys_gate_clks),
 	.clk_regs		= fsys_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys_clk_regs),
-	.nr_clk_ids		= FSYS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS,
 };
 
 /*
@@ -1246,7 +1255,7 @@ static const struct samsung_cmu_info g3d_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(g3d_gate_clks),
 	.clk_regs		= g3d_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(g3d_clk_regs),
-	.nr_clk_ids		= G3D_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_G3D,
 };
 
 /*
@@ -1433,7 +1442,7 @@ static const struct samsung_cmu_info isp_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(isp_gate_clks),
 	.clk_regs		= isp_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(isp_clk_regs),
-	.nr_clk_ids		= ISP_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_ISP,
 };
 
 /*
@@ -1522,7 +1531,7 @@ static const struct samsung_cmu_info mfcmscl_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mfcmscl_gate_clks),
 	.clk_regs		= mfcmscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mfcmscl_clk_regs),
-	.nr_clk_ids		= MFCMSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MFCMSCL,
 };
 
 /*
@@ -1772,7 +1781,7 @@ static const struct samsung_cmu_info peri_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(peri_gate_clks),
 	.clk_regs		= peri_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peri_clk_regs),
-	.nr_clk_ids		= PERI_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERI,
 };
 
 static int __init exynos7870_cmu_probe(struct platform_device *pdev)

-- 
2.53.0

