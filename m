Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635199;
	b=HbUWg3yJK74eSOQgp8axC+4bNd8UlCKaNe6+vqwdq7al/1zQGmPtvdVigdgQGPN7onTV
	 6S282wYxNNZmx+uhuEMveHjXCocYainCoSPUsVrmsMtUL4Gydu7HaMlgDmLp3RmqIXMiu
	 8aZ6cYsbfXwNFGmqDugd/BvhIVlNzkJtqs8TGt0/CXJaPHveQJXujSrylUOhnZV4Z7zDf
	 DAo5FzeJioGhK9BBCHTjhNJjPL8cZM9/mEMd3CQUeLnnnMmpTIZLSmBkQz1Ma2ZqCVGg6
	 8RBIl9/HOEIP/QY+qmpLpVU/QnyQGyIkFpclGVw5HftnmEK0w7ne5TMYy6DkWP/Lreg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
	b=BKG1bLynCkSCi4+tgZ//Bj4x+/paA2E5EVH6GwP4N2FVHwu1/Ol0fljzl+U34RX+1u0O
	 RiW9IIdGL0uu2E3vugcjc+1gqNLYvAW4i5j8Nhb3qcAjIlCraj4px276zPuXdH7EILInv
	 EvhjmSWTcmoUDaG8DUT6Zh/czISxvBTncnFms7qlFnrJHxlYBY6uYM9/cqVKMTSDvhPTH
	 G/jNyJyF/R480E+d4AvfTBzBOHBs2vhj9Q695l93oG0zpkYeGSv/HBYLh35LjBxBJ3VIT
	 E6lloWycyOUbxuHvpAYPdsg0PIu0qMuYjR4ppccv0UAKOtoHxC5/MbzfsEpmvX/ZtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz4SZaTZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC1A606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC1A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz4SZaTZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR85b106700
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=; b=orcjrAb1wZo86r+n
	MSwZrSP/d6thgd6mR/coavvm9mtJxGHM7553eX/f76eU+pAOddZYhSbwZLnMtmS+
	d+cv0b7mENzTWIEV/oIGSRN7uyVKaY+/ZMgUDuuijgdOHK5vdN6FiZbbbyXEPB2m
	YTYLGpcqwnW7vKZIv9AyiqVR+IdyCe3IIL/nk27vwmC0FEgQx/M07eNIziwIGuQ4
	X7OV+0ms6+P1hD1vMshrYluIuq7c8ihz9ah7yFXJ32wAZLhNMqN8ErCelx2HMlHw
	Zsl7FY0Oz0hAWP1C+MY6fVOv2UP+HajObJ1+09xpdqidpQi3WLaCvSf/iUDh2Ra0
	IW76DA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso30255396d6.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635197; x=1798239997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=Iz4SZaTZIbvalSSRv5102kw++UNmAvhZpQ0D2v91Hm66/4X9VOb24e3BUYgF8MBhI2
         9htpfjLyO+GDV4bUWlXGNO6eJljF92ylizyc0I+DZdxWDZaqCKemFZkY3rsqMBNfNG9/
         3k10qcU+vcE8E+yc+XHKu+Iu79CyB30UrYDlct8EHOEm/anFWo7SiHuMXmw4ErsZ8j91
         yIGUv6rHmeau7Hcd6NOyGKO2e0yKF6fn4OOIshia+3hwIByfZ8Mpd3ljGtAKVwGhlxVo
         tKOfIEyjabI0FuhKYTXskiLnhpPpcVrCTxewQ0DPWUELwr7x6xyiyP7xppBKTVL6m51m
         Z6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635197; x=1798239997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=0JYwerygrNGdKn9wtYv94JOkPkimMGoc9/kqwnlcMvsFB7bvyjIm34S6X+NNhphe68
         bq1B/mlBAQn68TodMiH3MH9WUF1+3ZHfpIVHGhWQEXWQJQRyzgWaIo0LC9AzoOfxMdiN
         8M4VcqT7+Zz3venlfaXX+MvSLno4WCO4Bgx59hnmmvAIx/7Av4G0u7EO+EMNqgqU4T94
         NDuQNQHkoLzx1Q75ohNekev5XiISLg3Q60M935i2d32EJ2lU02HBdrKdrXAaSo9S1syu
         Xp/g+BzFygUFbFFlfwNyUmba6WbwIQf+/iYUQhumBSPmG2UJtbu25ZyhDMRoWAawTqmn
         DUxw==
X-Forwarded-Encrypted: i=1; AL+hErE+HWEUJluE8WdIX7C2XFVy1YuvHCD5nYmbAO/8GT0ZBUtl2EeVRNcgutGT/4DMb5QiYe8+qaFM0n0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUd9wSHk+TMHGnbCyOGbM35f+1mDuZfHAxRJBc1Y+BEIp+f+dq
	EMOYcD5880BluwK7zTEBlHuGnFHDNQjXH+t+EBsSSKptBqEV47D8n+dXgcpLrvTnKoNC7T+CQc9
	7Vsw6zZEVRicTFf1YFn3FYdrGLFlXrjdSYfvsfMM5NKwdeXB4iMYzgFKiVycUhPI=
X-Gm-Gg: AZFdTZe76YFtDDwz8XVaM8rRd+iYOmquXtemeZEAp+f+v8/XD7BSkB3IzQ/fBSehgQO
	Mfs9U9v7hu0W/bWA2kqJoQRYE2fOXxPCuyLGdqJ3+zU6HK2P3A705ciu5MsNFXxqMKAc1/9KcP+
	XOb1lGhr5fA5JrC32jIlJIt3fgyjmoD7WJ3uuJ2mfiUKMWFaqxKQgwMy7sm+kTDAzfH2KFx2Yn2
	gtX/ZdltGsyEx8HToUvbpqMww/fCAC6olattRI/kAS5obr2ajLynAnLu+9TFzENVehuAUrr3DEh
	PAd4Stnl3zOSnzCT+1guQ9oHvQDxL9l9GRpiHvtHrza9Bdja27Ct6eslrfQoXfM/NGXqoezg8b/
	3DyLc3A4nZUt5raKjBWNLnqW1kP6l2S2XcDPY0gbdwgo78qBl4vpE6dBwMsPnYhnsopploxnfCP
	YmJ2O3TCPiUJjht+KNR1RoAdiCR37uhQyV4OpZEbCFDSPnRigYWL6H/v9n0K+uZeC+yWKN0U0w
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10553485a.46.1797635196877;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10540585a.46.1797635196104;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:58 +0200
Subject: [PATCH v16 14/70] pmdomain: core: don't translate a dropped vote
 to the parent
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
Message-Id: <20261219-cpr3-gfx-v16-14-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xe8I6x62GaWhz5V5+Q8GYyqfzK5EJsiClfbsEHPov4k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwl00kDxRt0Q9c/S7nwXzG34IqzNdHJLGEMP
 dDSbySuD5uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1fifCACClmtBXtdySTJWkaWIF3uWcMGj1MSGM/zjwRcuov9YB7xPndhX7Doylb7cjWeQofgo+cE
 rLkD3j0Ya5K2UmyAIgFsA0zzLzAoVZS3//tiIzrIdfUd/bDJJgzDFP50q1Ycm2Y+iaBYtix0AP8
 kgI6YzhRM2SmbiR/xE+JXtXjtVLDsbgoKyyW//ah+azwNHadNLT62Gxny+m2ql+Xcsfrf2HXJJ4
 RS1zFEuC0Ip7H972p/rXLPdC0EKW3f6SPpdmqFo+7IejG5RnZViTTLghe+fVdtfd+ZCwci3WMpr
 YfnEEWLhf/Emso2VxFJ0RrS8Gk/rQhKFTQ5yys3FyZdgpnbZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: nbgp6_lY-bruGH1TEkrC-YjZIjFLipRL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3BwjRddsC5LP
 8hHLL3GXezC4UZQsbQ1DcOYJ0BKVlNeiJDFkUOnFDCvfcloW/QLMNZLv+PjDQKyISVKv00LhenZ
 plFj41ckdy+/Eoqat6Z+kMHHNB2XeuCwTdZPRPjLofujgWNvz5cijOQHk8fUyKzd6X6sa1ZyIUv
 9V/l1pfDAnUpnUIaJosH4M5FeLQ7g7+KfOgz9itXXDjP7Sv9ipUVwHfe52xAv5GI8nsNc6zCA3N
 +PBwTxjUlz2ulHDL+hszMC6f9WXz2lIkdoZVAKAppXSmzK5ALhSCMymLFztJPdt+/i5X9tYYNRK
 Tbmo/dgDkJX787TJ1gc5ocCqTpt+VLqdguQRroQwDTETrtfik7wf0XKbukIlj0x6XsPqXy5igi7
 YiFno7cXr1mNtGd0AgfP9IH3CNw26XqxabWylewJ3zFuJQq3yMI6vLidA0UoC5x1pr+6zyPD/6D
 nATLTzEf2jczVfOTysA==
X-Proofpoint-ORIG-GUID: nbgp6_lY-bruGH1TEkrC-YjZIjFLipRL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/czwM+WOnIvQ
 DtNG9XT1K5FMBCR2oFCkn2g3fDzrfjIsLP29VudzZcDBAIYsG14v8I4JNfUrv6Eng903RM5prjJ
 PwkP1dTDmKfpkOejl5V0DuyWnYGIg64=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc7d cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=F9ctnXQPxG44Sn_I8uYA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

When a subdomain whose OPP table has required-opps drops its vote,
genpd_xlate_performance_state() asks the OPP core to translate
performance state 0. Unless the subdomain has an OPP at level 0, there
is nothing to translate: the translation fails with -EINVAL and the
vote on the parent is never released.

State 0 then means no vote on the parent either, so return it directly.
Domains with a level 0 OPP keep translating it through its required-opps.

Fixes: a5663c9b1e31 ("opp: Allow opp-level to be set to 0")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 9c362b4faa43..0545d5c68e1d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct generic_pm_domain *genpd,
 	if (!parent->set_performance_state)
 		return pstate;
 
+	/* Without an OPP at level 0, state 0 is no vote on the parent either */
+	if (!pstate) {
+		struct dev_pm_opp *opp __free(put_opp) =
+			dev_pm_opp_find_level_exact(&genpd->dev, 0);
+
+		if (IS_ERR(opp))
+			return 0;
+	}
+
 	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
 						  parent->opp_table,
 						  pstate);

-- 
2.47.3

