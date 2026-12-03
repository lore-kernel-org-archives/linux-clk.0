Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320475;
	b=KYZ/nFdhCz0SxqMNisV9Ku/VnGcHh85yaSAdNPXXZcI4v5MsNyUPnU9xENh/g9SHfVX7
	 sgkFG8yodY8fmTTG3/96QhaWyjdOGP4zjLVATpwP6KuPfC93+N8bVVEKIgavmxdzVaHEV
	 JPFNOp4EFNiszPHPWZMCUUULRugsPAF0kiUYLorzoyzcex6dFeyHcXrfkL4jMhV44sRjq
	 Sn/Fpy8xRzeBmX4QeB6y39YLp8t4KLCtv1PrcmTuoE5LHAPekJ8q0hhrj/tAQca9qJl31
	 iBdn/qqJ0Wa/Th95h7BcPLcjcwxO6oncqK8jtPHXVcQLvzGogHz6DZ6xCouzQvBr+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
	b=vRIomU4F/wtdlX46eSYA6ZCQQtW3XjMPnXTTRT+Oom0Wb4kOTJNsGPcBwl+W7lJKQ8a1
	 52//vxI3gcg0DU0dymWtFjSrBcXlOIRkmg1O2H4q+7jhNHT4JxJ01ES4WcJZN8+LE/kjP
	 7sFHBr+N6lPPGW/fWFYg+XQzJELX7dVJoaljaNE+hawyaYa7dhV4oSh2Rjkcgt7X71ij9
	 2tQa+HYfJoL+DJ71MpPPgA2AvWlhVF/m60isVswbo2a9/zMZT9f78Tc2XLZXUAn0jW8cq
	 eYdzd/4sqbjaDSz+Zv22kuJIB+y0oE8PYfZqMizM04grmVzMEyLGOxy0xaUpB5VojMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC53606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmKRm3444743
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 17:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=; b=bhfezborr4ItBNkn
	PLRZyrton3VR1cXhhxfOMKngi2Q98WfVztX75NUyxuJuubq2xiKKqE15K0WToNxP
	s7mpRu+fHCm4mu2nLPmq02HcVXC3H/0JvUASrjUJnby+7twKegbbUh0xYUmTgWy9
	LSzUBZ0ZWgp37Derf9rjpTFYRu5NxnldJpbVcyF49aM8NSix8bf2+tocqcMYZHof
	q6SAM453RDhbzX1cyucFYZuteyuEXaUp+sX/PQqdICOoOg0GWJNHMMYjlVj8sXiN
	nFCmjjXcCchMXJnynxgkV1U2lkFOfCsvxyhtyS742T5E299JblsOz7JtAyBDAct5
	h4nDJA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gb77a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 17:54:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so27918eec.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796320474; x=1796925274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=QO5DXdp4XNJqIOxwpdHsN5nm8ufnQ1z4+XLGWgPfv8UH3cHRwlFhW1a152EF62JBwE
         7c0QdIN0T6Syw4MfykKpFMsjc+h/3zKGUG51OHaTkmJYD5moDygAK+aabmeFPGE2AfSs
         FKp1Orh+R8yoYiI1GBRWI2km6c3n/IWnPnWNLWAjAvkkICFT84EH19pWmu+DMBByQkMP
         m8PrR88XKO+wmNO2dyFM7+8azCXWPUgv2muANVYsCTvdlIwZBnMRLsO7CuQOqZcQ7YCF
         BD9R0EuqLKzxg4BZ5ZT4aItBdGttDzx30/NzXL3+d0PYL7BRvVR/flN6e32L65QtBgjb
         KF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320474; x=1796925274;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=tTHW04PO0RbrQlUJ30TqyPOYwjRNIBlCTDhHRuwOLGTf0906K4NI9L/LcBC1NUQEB6
         EwkjanzJ3nZ9Skd5ZpeiY/vRVfETPwm2XTG+idMn5J3HgE66yqZcb/JmwWCovZvArZqb
         EOMy56UoDfHLQmPCnHn3I+vER8C41nusF+paWFd71sDkrmZGEU5YMqpy3BaNvUlJvovO
         SIcFoKoH66IeTYenb/H8n4xNVnzdBM+r6xPAdS6+YetkwHZ5ny0VPS3FVfhQOi+ZyDO5
         uknBGOlI4ZFr8w9GqRs4ML0ACPBPv0tXhKpPmNDUQMEuVzs3UlhAugWWJ2Rr/GjAxgjd
         EyIg==
X-Forwarded-Encrypted: i=1; AL+hErFNsT6menPKcfExvkixzJMomehFEwS/npLWovfiFA/EgHnrD7hj4cUqkRLgJPrAI+EvEuCKdvtnook=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QcxBfSW1pYRwjfr2iX+CDzcRlLaN5gw27Su7EyTea40qIRb5p
	h9XeIIYQB5l+Ks/GYH7Pf4hZfCTxgsYUqdNxnlFHH93A68Vo531X5rRZZirTbAB5H8fFUFsG/o6
	EEW0Y4jGiyijCLQY3oD9B+BtTPWd9fZToUxxoe8kg3BJ3hZDMyKdrHBu+88dkU2Y=
X-Gm-Gg: AZFdTZden5fnB6Hvkb4Djr9SJpNJ2Y1LVy+8TL4fJFN4jO0iTc1uV6Zef0Tvs0i2K6A
	fEKLbM0RqRYV3W1z5prOnKiUnRdjGbLtn+HyCEkMY5Nd8cJOXkvg/XEwMR3/IGCKimW98J28uok
	aMeUDc+O4JQ/IGyuf6NUdsE95mv1TmVurwfpnx0gZWMpCgqxZndJUjsluRrv6V5ueR7a1oWpMYI
	6kLq7wvKnNJnkQjzKbvcJ0VMTtfvpxABD+c4EGGfHzsMO/5unflVeMpChebEzfrCXv+kFnFJSOz
	uqdD9sfIgVf7WSuc2vEKAu6IlENVYr6b7jTGsW+hechM+2us0P8CZdIUXe4BVpqkDh26N6NEUfu
	qJWtOPPiMQb9WPVaNB4y0Bk6X378wVD2Fib9pBoYUQU9PILZFZT+nZnTjPht7vXqxJSk=
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942818eec.22.1796320473797;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942799eec.22.1796320473150;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90552149eec.0.2026.12.03.09.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:32 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Thu,  3 Dec 2026 23:24:30 +0530
Message-Id: <20261203175430.2640854-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com> <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com> <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: AtCni36PVSF1NYSgeIcgbLr4ZyF4aW4D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfX+akMp6+R49Rp
 WwWYxFWDLkmb714zznnY5EZBuTo/6HHHgcKDJpA59CQ1hHlu3gWUL61P8GsH1/Ec5Fid3rMLdnF
 9W/opGGR52at4fmraW0MdPaiXJCzhnDTPvocgjWZwJocXTc1AfZjzU9t4APopMwmc5w9ylmxMrh
 7niwNGgD3kUbJJY8B/dtSze1QyNZT2vSBnJyQVQYaieO+IN1UiV8b3S4me9eiPv0UAj/6zj4e+u
 qdYlxSEdzkyDjg4mTOn1sQFr5IKKEcZNBE6SXNcPcNdehTR4wDbfodM/2vuopZ888glXmsNCd5C
 GeihMRtJMIvR8I4zBLargu8r0zKNGaEe8PqzzTS7S7Im3rM4R5DGoTPH8fGlRM2lkndLffpI15y
 v8cdKmdKUUGsyR0UIZgU1ZZnT1FC6OS0XPvm2fIBq5xSzhlF7/cCOyJ8xvprKnLfoQj/Q2eth2S
 xh5zKYtw+P1kwVBptrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfXy3Ds+PqM7uzN
 vfLXAKfCOsPFbN0AsuBsdK5lUXoeRvQewkwcvBPnDdJDgMr4xxl5gJZG38FOtJv7bQkTf18pWoG
 Jx0IWpih4gO7an+kfBr25ROUnCtcaO4=
X-Proofpoint-GUID: AtCni36PVSF1NYSgeIcgbLr4ZyF4aW4D
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11acda cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=idjqLwiCjBA9pFW0ahoA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030071

On Wed, Dec 02, 2026 at 07:13:49AM +0000, Srinivas Kandagatla wrote:
> s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

Thanks, I will rename the registered clock to lpass-heartbeat-pulse in
the next revision.

> Pl get the data here.
> data = of_device_get_match_data(dev);
> you should never have this error because your dirver will never be
> probed without the matching compatiblity.

I will move the match-data lookup after allocation and drop the
unreachable missing match-data error path.

> may be just add err label here and goto from the two err cases.

I will use a shared error path for the runtime PM put after
pm_runtime_resume_and_get().

Thanks,
Sarath
