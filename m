Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589788;
	b=5eOEbdshzRy9Q1KuRJxaU3YMc0yqMB8se0edReJYoYZG8zA52HHAw1jwNkmqz4ECq9py
	 NoHFcEZ3ujKr4yvMMBJ3fgaVmnHGJsQRaXy3vrrY0OmeeMO7wTANUBHwAbtBBhEFbQVBv
	 BBojUmafhk/AhEaQ28u+PuDDB5c4Spst/qp9PpgRvTl2XsWMkLVr/sjpkaFxubKDpGybF
	 yPxr/VrJwc2gCC0gj870g55vkN0gaNhaNuBajbZMBE6A+a4P0S+ydUDAA/iQ2AgbZhUoQ
	 LKq9napOv6jpcWhhgCkJEoCas5fi5LBAgTG8eheOwbkc6CuXQ+E/f+xE0MIenFUZejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
	b=3UyHM+kvJAIZ+BoyK3GZ3LsgbrlkfMnTZxrDIS7C1h6TnjSaxwLQlvRbZHuTc+nA8j1f
	 Xh52VMSDYYXVAcqDqIt0X01kP93iXkk9fGkXQ3epVc7/lw5P9IX8LzmGpV1ttSYcDSRcn
	 Dmjm4sTRSNW/07OPax8DWBxQUpRDt+cZdM/m5+fnuJDvrJvNO37qB9kXdlxTyGD4ZekXY
	 /R4QxZmlOLNDZ0QEgKLotz0W7T40sfIP0RoOkr5/Gp3p3HgCYaOmRLy/K98Z1e3xk+YlH
	 X4VHiQT0dTruxp1Ivpn61KgfwpP/xMO63RMeU9H4gQIHeR2IcmlNtUsIm4uae2StKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncEfDbbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQbubMeu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9ED5606A32F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9ED5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncEfDbbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQbubMeu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4dV3189065
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=; b=ncEfDbbs7Ydug4rb
	JnfDlY5SdjKbQN+qleu2YW3DqDDLDxYL7rXzfcdQs6wMwz0BcOIojGlqA+KuabLJ
	Nqb94g4Wr20mFJTxqLdMvfk/h66WC4lml5hgQK2b2tVHpqxdy3Hkej6IKD7LdQq4
	hxCk2peUVrQBNcFKAfybWh9ll9h7LP7svsCZSQ3PEGbe94T44M/OoGBLX/+t3zYB
	Yr7wnw6ylS9fn2n6TUGEkt5w+Bujr1Rg4qwU7KY8Mn1CnJdMD+UkR1sOXNOewJu7
	zDur4B2pPKaUZZlVkFLP9vfkZ1I7Va/V7QkCp9NSGAEaW5dvysS3XH72yOu2wPsF
	LJSeqg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313s5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cf0da7f56so420601285a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589786; x=1798194586; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
        b=VQbubMeuzNSpCK3ggiK7K2zhql4l9olN/+0AGj/sssTOKCu2zTuRLW/+Eec5K36SXz
         e7Ck2qc8uTQoJeNKmG4RKQgaiLFuw00qyexMsGwMHU7n78BLirK482SN2YGlT4AB7rt7
         CdY/EpLUJdQiw4eC+PAzY+NGikgKnw1mFe0RjrDXTAUHK7jJW9FA//BQhjTWiDaFjOk+
         RLN5mdg2kR2M2Tlnpz1WP3fldWVccXi9TfV7j7l4cKeJENyiRKo8f7jfI7zT7I4CVI0N
         8SfwF90gTiyMvc+UEmH1ls9pgMEIs5bgRk2qr3ybbCKEV1c2pLH52PVKwoOCBtrpUhD+
         BqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589786; x=1798194586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEQMM42cm7HenrAVC44saXYcD8/0dFnvTun+jAJybY4=;
        b=L6eXESt9TaFMfkJS3LYNCv5/iBU3tpSTtD+oBFBKNv43dzeWCPYB+7FdGI3MHfBc16
         61MgaNQ/Y1Q+dQ3FsGGyyafmgPxP+iA7jHKINjPbB0PAPzeGAjzL7lZnV2B78wv6hyxn
         TU08WQZBSmFz6Lnr8mPpd+OSxAL95o7EP9EsyHHefdAauA8ppRBpohWYnCCC4RmUeVMg
         zDyRP4yJWp70IZgOKHKZuHXBHt5zT3zWF3/rujTX+/mf00jwWTTza7JG+rumnYyjbd6c
         TLhyQV3vgldqLWVX9rRYnHiZRyzDVkt7KQUj88AZPsobpobmL7N187Yes5WPUz1kxGuQ
         cdQw==
X-Forwarded-Encrypted: i=1; AL+hErEYUCxZIfVvvLajQ4fHITsfdG2HDB29uhAQCV6x65wYmIrwgPEMjduZzciQGV3oPrPYoYt2OUH4T/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPbZxFEbHigHon6Sv+j9m4tdqfq0chAyw0IJmEiixIwmRCrMyL
	0SYaasXVSbaDFtShoFYmwq/Et/OhSJIC/VFlYeZ3CRg41VDkk1K2AjZ7SqNo4l6fX9+S65qMh/j
	c7TI+0MgsAq0mhFH1JFe6vT8mYg6BFzY5/Lt9KY7NmDlkTnxaynbod7j8A3QhEFU=
X-Gm-Gg: AZFdTZfbQKNKJ/GXWhDMzYQQxFO5pl7hIuLroqLr3hFL9lLGnkI81jRFm5lAmkNl2gz
	Z5G4qDdshwslCDMhGtdzPPX2zdRaVdELGYYXvrxUvZdDJEkqTf274/F5XsoMq9JD8NgJdU5+ZRs
	LkdKU41qqmIxtDtnDPN/dMmTHE7S3kDS6CC8ZJeo5cRMU4PiStJ1PbXiWewazIPXyZ8Z83HtnMg
	2shmBDqMgpcMchzGctU/fbt7fHDAUSOID0hth/+ww4+A26W3aRIiEhIqHs2QX/x0QvsEnsWKekF
	OvOp96xB60Xc4Lsn5SzOSIvF+nyIU7kVnnPy0exRuJ+VjlduTaGndod5LCRknZznOrPlMXkxiL2
	zMq8QKajrnARN6f29FCeaY4JIC7cFgpBaxeCNu6HzlnFILFoaNJL62TYbJqpEX521VVgOWPs80A
	oOLg5cdOOQRNJAuQOa2ffpcnrTZKlE76BNwc8BJTuA6xUclfHRDPpwvPveqloByQHiY8omoEPHb
	Q==
X-Received: by 2002:a05:620a:2907:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9504d70baeemr331354085a.36.1797589786178;
        Fri, 18 Dec 2026 02:29:46 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9504d70baeemr331351385a.36.1797589785731;
        Fri, 18 Dec 2026 02:29:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:36 +0100
Subject: [PATCH v2 2/3] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-2-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kkcX9AyYXppkkzlKUl+sbnYBCjcCwBS8eWBdyowr414=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsRKgGrsYtdxIGJXkC0AQI2cP1MHt3FIQv9m
 kkGbjlPGG6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 wwsiD/4g39Kwt/bWe9EltmH0/d6d2uyUoaw2tJ56yU5o1cx95uirKhsoO237hSANMnM3v5VYVOK
 9olKxdjFtlQQcuIWNAZtEhZUHy56lPZupiuo3yTYjIoxyP06KGZNIQxlT+Ej/O/la9kb07Aat7j
 wrAdD+O9+Ji3E3k453qhVIHLPHpvTPkkVgNoLXrSDSy8U1AXVzPsdKZigFWloL+iZXwLbA2jBOo
 tmD772NNr0skXH+t62R+njBhi1cqxYWwcHVvd0FPPcRSAB08k4JdJSvw8V9N5VCiMXVK1gBqegw
 h2NqFTTG5weKaJN8W0M3nLS4Ivg+UQbX5Sn15F9iloLGgUjIy6qCrYOt2kd9w03RxylaM+ytmxT
 qYtQWaAABP0ZHABrQIFrZyxMkUe3TjcPnlCK3MCKJuF3vknX89fkcld17+Ecb9WnxwFJr3y3kBl
 3JquoUbXOmkW5AEWTTAMDFPOaSN1uZGouO8DfPgGWal7L7aRizA0sqZhzDcuX1EKdXRKGN8Cwc8
 WcV4ctM8iaLK2F3UjhdrE22su+i5RU8WcvGlDGbfCDW15RlYc3lIdZGJjfG3c8rWJmjStIWYAa2
 JOsn2MhTqKBN+b4KDvs8N6wCZghNLZUb1zTZlUzixnaSv2azTO7hs4ED+U5Uu4m63gSIiiSbrJF
 Mx1Ajhs0rNv/BbQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX3prxkiZfP39n
 DxFhr+nuMz4JfMXXJo83OsppMjs815uZGy5yuyd5a9W4hOIKaQbrgnhAd6NVM1O8vC1vqq4X9Yn
 n1USzffaMapLCeivz2CmHdNLuD4LB9k=
X-Proofpoint-GUID: 5mfm-osUMwFtZVq3MOYjhVH_oaJgOzRD
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250b1a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=TJNC8LzbHEPPVbfsQjQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzpel6NIgE1kn
 yT3bbJ7mGTLtGMkPYVi164flXGlpnV+W75yHWf5s6jrHT8YePDchjeR3pvucce53U+CFh2E6C+r
 eMVvaGNh1VcKNpILZNUNnc6ddxsO7IG+2YspI1IjtTDBHg3VDpZwx1fmAk4Y45iktIjUWxo12Yb
 aVjM5Zpo/sbw0z4MBw0wtr8yVvv5abg7sHqGsgik7TTNWGN7e5s/qdnWIKhe0Xy+wknAWthD/WY
 gCwGR/h9rxDpeLk10hePoVZT0Zy9NerxS7izz2cN3F/4zddUxy+il+qtbk7bkjN8PKOPUgbRsB6
 ybVOct2OPR+SRi44l7iTQNjvczVE+pXuTOKdT8gTXA/dTTrVFljFWR7eoDfr6Bxt1IFT5iEA2+q
 2fzELrBxi0tHBmwZ8h0l+OeOTQLUAxydeilqorSe8yoTOtIbPZ155dyiL8KodCYbs/zvPaWwL6N
 hhN1URL/ULcnXjdKXeA==
X-Proofpoint-ORIG-GUID: 5mfm-osUMwFtZVq3MOYjhVH_oaJgOzRD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
the same as qcom,nord-tcsrcc on Nord. Update the driver to match.

Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/tcsrcc-seca.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
--- a/drivers/clk/qcom/tcsrcc-seca.c
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
 };
 
 static const struct of_device_id tcsr_cc_seca_match_table[] = {
-	{ .compatible = "qcom,seca-tcsr" },
+	{ .compatible = "qcom,seca-tcsrcc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);

-- 
2.47.3

