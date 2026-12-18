Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562788;
	b=3ZzTq6pvrTGemRFcCRzceMsThehEijtIwbkO3rz8b3B0cBN4oPp8aW8RPrxScVAqAmL0
	 SkIqQdw2C2dtp/e0VbZsFVeZUNQnkfjEZN5NJaVOE2sylMNxwcn0LmctMZZnVNjtWFf0S
	 jpMI0wceZ3Utp+xiPo5rgEBs4jua2dB147NI/Jd05CO7cSPUufFCKFZfHCgClAPn62CK+
	 WUXPbdRgM5EH99XqOCfcZdIGLja0D5gK0ad+CUVt8yYeAj1alH0n+ym5yoxHvR7yv61eb
	 ZQ49pR8wp3tyE/j8GOgL+tEQ+g9GvAjaxjh0gE4icWnQ0tScTibtVMpG43KU4UfzFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
	b=4M8551lMCy5nfAKyHo3mpJ1p0HNnR6rkmcL9dzryij1ZCdTPcgMZ/l0SNrtRdh9f5/Y0
	 3hHWfTJA/PlFlChXsV7gpPkrlQufSvouLo5a9EkZ63ijAYeMR30egckyi5mvnOmKnwzYt
	 BMFQDOaVmFARFUKkoYyl9CQo6SRghhx03ZPizX6UpmNi71K+WcjjIDcA0Nr8w0TMCJF3T
	 N1fXzWrKBxGuUV06b7Kg3+DH2onAdjD6b3A658yqvxj6/W03itEaYB0B5GsvALZ406jpc
	 dMWu458xy+hwy5kSfhgDU5vSU1IG7HbVhishVJkbJfBggDbcMYfTJYg3DM/43soiYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9AV4mHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yln+npqJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA887606A32C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA887606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9AV4mHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yln+npqJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu61X2729616
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1EKu+CiahgHmOjHg/ge1T5
	5dRqqhOGiZypHu+RolOHQ=; b=S9AV4mHzbAo7P4ff02wIYKSJ0Qnyld3qUlQWUQ
	XqdrhlLYuCAEGS4rZxuNN3QMQsH6nlLHHbbkrzuci4fnk+XKuDw+aebR1oRhbbX3
	XQQNsmx4tbFAveRuDs3jOWMBJtDUPS+x0HwXoOX/K3fncI3qsmjzuF3eozY5YMd+
	QfcgqZLd8jcoBrz2Eug1Fk5NEBBNHgdmuA+t7LQ5Nb6od4P3l21q3cvh26g40E2l
	t7+jxYf1qi3nflfQvWCesIauFVvH7bubfqaVpJDsAyvvZf1ngeLauGD5jovfmqwT
	Kz4n0S4teBIn0GvZaqBb+ZHCiwgbeNu6ect42oqFvPTieO9w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tkt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so259138085a.2
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562786; x=1798167586; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
        b=Yln+npqJEdTaP52stkSDK+CFR49HpGbs2siRjn4OE28PLAM6yE8awyIuV25lVxaO7f
         DQsDZndp3nPcrty96PK/nCdR0E07pjMOAfYmePAhybZmd3VSkCdroMdZqpa1ccg8+wrr
         l6cAQ5bnPR2VN9Uf6TepYiPFhiTY+NsmRkbUNqcnwqp8xVL4rz/1sPlhFnItLkAyOrfN
         jmQ8dGnUHhm6YmTfeXBdccw5iL+AAQ/xUHtLXulkAJwx55TlaIrxZZEArCPCRmuMczjl
         IM+I2OZ726OdAqhFNeHMiE446A7+qpI9K86SwLAkWeJv+X5ilzmIjgMyawFW/wJAHBt1
         wFpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562786; x=1798167586;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1EKu+CiahgHmOjHg/ge1T55dRqqhOGiZypHu+RolOHQ=;
        b=xzutHDpQNad0clXw6sspr7BQKtYbC1pPy7erNRNa/xV5lEbMd1STDKJAo+Lj9WfyHQ
         K7BaaO5mWstfl8lpb8ME+xWL0qwdkV4/67mucZ7Mapt4jnGMIEDKekzSOGl/bakKW/fp
         cfBkp6edDHS1+CQfjSBRwZDT7Ap50ULDSb9xT6Eqaj+YH8HeapmjdXFPFa44+res/+vU
         k0U+O6nQCv7h8TlYCr2VWWzGHV3rf1+aVYywPhOfSINqIR2zzm36osr2lSaLdfLE2YRh
         FD3cM8aQ4GryiUwOMlX+bIBlpgJ9h+ae7NRBWbhmMgUIXA/prXltKAHsWl4bSLwhLo9p
         iMqA==
X-Forwarded-Encrypted: i=1; AL+hErGx2UHdFyKGq814bTE/rCQ9mvvDK2XwNPdf1MvoBmRbJjeNIUjPOIkAryvfLUuPZ2amginif2WIEdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+9aLeVN4VOEkx4WBPVkSRyOe/4rgHrIlCKHSraT43ORqeMwe3
	h4ed/8FquwdKlN4uWJnNhb7c5SM9Zqe6oPT4hf5Pct0R7ocqcLACbXc5ziYIqBjLg5prTiqohhL
	dc1nM+I5TZFgJqVNRFVfx1JZYrtVRRvT0zHWRQNDw7tVeqquFO3CGI7XRUPpGXmA=
X-Gm-Gg: AZFdTZeoqVqsLTr9KRwMHph+1QBWX1pR+O27YRhkJYuXLNmnR7s98ladpIGzPCaNr7Q
	kxdCd7qPuhvj9rrYq4HvVFzXn1ueI+wb/g5RggO0cyXLi0RJ/d/+rNjTcqXDVx4+FGdEXNuzENK
	dL62AMKVIZw+HZyhNfPU2sKPAwt6nOoHRJuaQd3ZcaBhnlZIJytLYHfN/3xUfaL7uW5AW2javy+
	3sn+3o9ZUJBf10NJBEqbfLozb8OlBGT1C5+SExilt6i7Q4expCLT/HM2JH6KqMd8SKf2H6/x0bB
	CW5AfoIiq+WGW598kPu5x3bkNoYdX0Jk5WTHd0dahG3QVrQBzAaGSbmQUxBsifJ2Y4siQ7WAxBd
	Z9CvUw7O0//mDUMi6xQ/exe7isb2h/G0RxFW17LblX1Ny9I6rnZfj8ppWmTTGD3b8XN8nR/z19o
	T7fc3ihvK5Ya1kmFi2wTBof3RFdlQLsCXH8iDkghnpbABBtAvTGLps61k0on53Y/F4Q4OYeaGk
X-Received: by 2002:a05:620a:2414:10b0:94d:1827:bf88 with SMTP id af79cd13be357-94f123e2931mr554774585a.36.1797562785918;
        Thu, 17 Dec 2026 18:59:45 -0800 (PST)
X-Received: by 2002:a05:620a:2414:10b0:94d:1827:bf88 with SMTP id af79cd13be357-94f123e2931mr554771685a.36.1797562785371;
        Thu, 17 Dec 2026 18:59:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] clk: qcom: fix the 3.072 MHz I2S clock on MSM8916 and
 MSM8939
Date: Fri, 18 Dec 2026 04:59:35 +0200
Message-Id: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJehJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bTMCt3c4lwLS0Mz3UyjYt3EZPNUY5NUQxODJBMloK6ColSgErC
 J0bEQfnFpUlZqcgnIGKXaWgAOGZXHcwAAAA==
X-Change-ID: 20261218-fix-msm8916-i2s-ac7e34e140b4
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1041;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xpkXTnFZl7SCHaUdTifY/A2hzb/SOQCgYgCb3FjkUi8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGbV+7sZx42jFdOYFvHLy8/ZP0bnGuXuYLHq
 gHFxrjmzyeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShmwAKCRCLPIo+Aiko
 1b/vB/4yBK1I6nmhe1mzByBWqlhxOC1OTS6mLLoIcw4NXtXbaCvChqWbT7a09XDxpCA01PEZauK
 Ex16uYZEyUZ4jWgYGUl4OAaj4O3zBud19Y2sWzcx4T7WUxg5v9LSU6YY9z+HnG0D1VB9AzaootW
 vJ+BTcN85pJLDvObY5rW+pkcI4LRlj5g/IlIsIMCpGEn0i+BJN77g/mJU84jby2Q7wJ0rqB2MdF
 dtxSnlSaw7EMoM+AkRgLtfusMpBMh4xTO5fYSIZNAWho0vmZZYBLJ6+NJqH5c3LADcPKD8PSNvZ
 exN1qsAkOEy3055JiAnGwPwlrjfbFZ9LDYaYiWjDCnzEWOpE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: AfPlL38ht-KIlHgV5y5gtjT8UzPMqEW_
X-Proofpoint-GUID: AfPlL38ht-KIlHgV5y5gtjT8UzPMqEW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX1Ahz4ARTKz+m
 mbhGdhcB+4SB6XZ12oFN0kUzjK/cl3DtazwEtjzQxRPJXdkadW9prgFfClRZeELbpkz3zS3FU05
 o3F4WOP/4vqWZQjE9W96OrGo9odl1gPJhkoqvY6PuI3jB4Rjh/cPbe+azdXM3HJGDgPvXuCFCP0
 5KEPN3shdWBYprz28O1aLPvmnC0lgQ/E+oLV5jWDveqoslRwdse6yudg/xHV1earZDmlt+aUEa0
 fGksnYU74LOkfiv/DJN+W1jLSsKC8KGJ1onsWoFPcZvbtdtjMA5RiLWwT50fN3xX5KinfibYHDl
 AvrF4lToSvZfUNnnaPgDZD2if4mX1YMdL6aBQmHEvN1KtNez/nbeeXk/0qNc0qCaI1WKS9FNAgf
 JeoAbmKmarpIqK3XAyoFVPZm2L+PKDwMdi9nY3yQWbScJgV1iL2flmXaXkXklANcHGmnxWmFvrR
 pBMOUGdMHg5YyT+yAlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX2Ojx/pG78byR
 vc9My81u0rrPEL/+43hADcG2VKBm4LTLNdKKvIIfkc//1H0x8lXVyi2Q4W/dN2fOT90ByYxqcuc
 1wkOUrooQ53IDNIQa2YhNTUwk1YlXTw=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24a1a2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Cacaa7NJUTYDPR0PNg0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180011

The frequency tables of the I2S bit clocks on MSM8916 and MSM8939 ask for
3.072 MHz with M/N = 4/5. That is too close to 1 for the MND counter:
there is no suitable D, and the clock runs at 2.304 MHz. On DB410c,
32-bit streams play and record at 36 kHz instead of 48 kHz, and 96 kHz
streams play over HDMI at 72 kHz.

Use M/N = 4/25 without the pre-divider instead, which gives the right
rate.

The MSM8916 fix was tested on DB410c. MSM8939 has the same table and
gets the same change, but I have no board to test it on.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
      clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock

 drivers/clk/qcom/gcc-msm8916.c | 2 +-
 drivers/clk/qcom/gcc-msm8939.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-fix-msm8916-i2s-ac7e34e140b4

Best regards,
--  
With best wishes
Dmitry

