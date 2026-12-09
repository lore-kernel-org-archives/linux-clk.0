Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816923;
	b=cynMxOpaq0tyJtQkSDqZjeYl2ifv7l+FmRhYtLTNjLK60vbhk/Hzhg3LF5o/nrsK0kcx
	 N8IdRRqVR8vHKROvzxsg+1zhzJFWwWtU2a9hXA0yj/Dgj7b+SW9+8CxAYAOnqX3yZ+hgR
	 v62gVy4IbJqFzv/B9GAJbxZPzKgjWpJrHmRBAn5euN86TYT5p8B6hvvYc+pXdAp4a5/4m
	 XUjI2JZjR5+b+kj71DJgCKuwRtYMg4967/arur36FlmlKDSJ2CYWsOVXymCTPdYesu8jk
	 L//GXqux34eiJ437seaG699syJimdTdf1COq63sNAHolfmKaVWQxyG7Ucv6pnFnK29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
	b=kUykyZkXLdy7vOBhDJdxRc0zrg/+KlcigsUwtvfsa6BWmoHJ1UqteIr2gkvYI+n4S6+R
	 K+LGsZL8LYHDrrXPKcNeammaBv7H7UWe2zswvMyNezJDqYyHzZYUkdzR2v1mn7B11dd6O
	 lAV1CSKo3qDy83k+SCiTTCoFjkRJdh1m6j9zUxOvlenzsBxHKZYFsBUQe3D/lbNWBPnhH
	 JJpCUGF53h1JrDOBdLSJyXxLvXkYhmx/wGhVF8yKxrwEG6AfpzEraqrPJOnBDwDxyTd4g
	 NjMDeTbmRX5rPylL1kJ6raF9TZEogJ7W9+COJy4sDN3aobhDtpOQrpvwwiVdAoZPmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpSEG70e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NF4G9gZ8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A016606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 11:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A016606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpSEG70e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NF4G9gZ8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASpIZ1101210
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 11:48:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OJZ3VHfCxJvYnvr7KVi5VQtu
	fvLdGrsjWJreDW+f/uI=; b=KpSEG70emKGcO268BKmhnZXu4sxDZ1IoAo3w4yIU
	Etz/9Y8d5wBUkkKeOfgv949KEEm3p7wka1+nJenhzOok3hidaeq82qo2NN1Jp+YJ
	YxcJXY4WaiGQDqmnqTXs4g87jQAlJtu78oKTp9PwIOKMbkS12QN0HPMNImFMBxw3
	eJJak9Vs3P9bP1/5ATFUuDaqllipnJHroWDHsn93g0iPB2+FTN1+sdV4+qQMzJ5C
	Nbdv6SGItF4eea1Tq4P1hkX5Q0pD7y3FWENzgAE8qIN4QPTJOTy1dg0JNm52eEhA
	d1q/clLBdwvp9T0UVEAzbUQtvEoWtRfczmFu+ECKj/R83w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh935p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 11:48:42 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99063f4065eso103708241.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 03:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816921; x=1797421721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
        b=NF4G9gZ83okLBxM9icXteRwPP5G7ZA6nGSIbH+iJM55asciMOSd2S7AFuKPtL3e+AN
         t+DNZDeNuzh6K9bRy8tshr8+V8nwkaAIZWsZ0eL1o1mVuOVi16/nbe0iBMP9Qq2SUshp
         Mnl3wf75wntEcu6gGjEs8abddsYbpzQVFEi5gMQzZmVLIvkrHhgtI6Ngxy8uCZOBejzF
         N6B/9D2wHiQfGITW5K/PZZJ2dfhcI14ZG1AMvzARQ5Po/gHvSQHH9qaKzZDUSyjRszLj
         LZoQqQtbozg8Pyyq0qefL+sKtsdvbccyvI21r4UqCns5IwgTQpwP6Hfco60XIi3C+rs2
         GQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816921; x=1797421721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJZ3VHfCxJvYnvr7KVi5VQtufvLdGrsjWJreDW+f/uI=;
        b=0sz672WwKljHha2dn7JsXeqhs+N85aUZbrWkflti41LeBeTwziLU8ZMGI49wMWPgFn
         Fph/bzyITUpWdFLxKh4w+pSsUvw3o7IUDy5VRiwJi9Ra2/0VjxWb1FDlYGZZACsSf75x
         7NpbjMeEYWano9u23GRJY6PnmloO+he1VCrR+7tZ1FQbj/1Rcjz2lwuy2JOBzH3EItvv
         l1OwH/9iIaCA5BUyj0sQV2swRrU/MqZkcyRTd/mEhz5/5KSFzzEVgIAvlS+iTtxIp4LU
         iZd1vnfMzYf0fiBm/xl91CclIL6Pb1tDhYnQ2GP7Lmo3LyxYIuUTDHz3jvW9yMi+mNeZ
         gqnw==
X-Forwarded-Encrypted: i=1; AL+hErEmsT63pTna8Yp3M/Edfw0Rq+sxbGzfvdrJXKHzcHnx9tM/wl4rMS6D4GTUD6FHlqcGeb7WDRoD+38=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqvhpD5cjhfMd2FUbhBJYKoQ/9eId3mz9Lv9vsmCidMzCTeq4w
	66k6+19JjLT5z839KMiLYm3Zfy7KlR3kSaeWI8X4SyWlwA6UKzk7e+W/etbVUGHvKTq3S7LHhAK
	C0EwZN0f4y3SE4tb7s6AG9nUA7cRzIoD7QYbznuIrKbdkC6XPsb/9XfgaIrBLPck=
X-Gm-Gg: AZFdTZemUGYpLaShmFpwBsloo1GtTEI2AZ/Q9K6bchLCcKvJb1zTArrgJHAHlr4Jn5O
	QrZgda64HtiNsHrgqJBrivb37F4gHRGOhw1CDf8PEApiunPHvCG2AmS6hS3Syh4ffXLnnvTQd4e
	89FIKXgBl8qVu1UbZhPLAhdEoPAkpoLOGzYZyRd7WgpJzFC9E3+BFfOwm/hwI8iPGdA7s0ywdFO
	QCmGZ4SjXtetIxt+9UVROkdgqNe4xr3RlMX/kgAq0R0j4VuLl+Ok/Yqq9K/8XlwzVjOkyiop7dp
	pCa31vxrxXuM4qP7rwTNpje/FZ/AyNi6qpugTRpXupABmkryo1+03MdAkX6vtvXfm3D2abhszMH
	Sx5+0HtUXTRO7NqDXYHzjkmNhbxBimVw7SpOYXaq/eqZ1vtfKrXWdxqQzbyFd
X-Received: by 2002:a05:6102:5127:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7db48ae04f1mr732073137.5.1796816921376;
        Wed, 09 Dec 2026 03:48:41 -0800 (PST)
X-Received: by 2002:a05:6102:5127:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7db48ae04f1mr732060137.5.1796816920764;
        Wed, 09 Dec 2026 03:48:40 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm5889144f8f.52.2026.12.09.03.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:40 -0800 (PST)
Date: Wed, 9 Dec 2026 13:48:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
Message-ID: <vygxearm3q3eogf5v2tnfhoob2qicdc7r4jf2ry3sa7dqzm4es@hkisunr7u3xr>
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b19401a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EoPi55CYeuIai2Ym0n8A:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXzhXiJWQ3aPJu
 xgydbtlynZhmkRsHJcKbK0fm5ZNo6GVlbogzsqMmZR5xdU+EEXajs2PKyrbrD4yNSeHGfH81rcu
 DfPIDEY6/PK5iKTj68rYaRV4DczLkz9VJbiUJ2T93k34s4rwmoNfr62sFl/DM6OoUPLAXhZeC3c
 /6hkO4rjVPpQARx4nr2ZFqlxzu2MQAXdWJCiNZ2VwNXTISzLZawkHGvHNeGRX4XunmJufk+EJof
 db2flZIqdQceL/U5rHDA8SlxOfxYZE6i61N/hdo7h/y2bGOLr43nCqVM5C50tEB6TAYd+Wk2FwR
 9RhdgbaLURjt67jYLMG4El5Mnx+roEtytsB5PgzOUGhFDBW2U0k2EnXQn49J51ZqaFCxQtanzhx
 3m34cxfuHtG4MVc5t16ZFgGabEZSYGJBbz3JRnwJSipV+QGk0Z9uB0OcuioY3IUyoAoBnQxwFt7
 qZ5zXoLDJZtdo4AA9Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX/541X+c4VZxB
 7PZVCJ3/weXw5/2RDdP31n4jG3oVy5O/9szQI7A81+F2x5lQCmyoruk4rrLOsaepgCEvG25nOKF
 sOAN+yVLX4qhAskXqlfatOdtZntMnMA=
X-Proofpoint-ORIG-GUID: B2mr_ii5U3qw3KuGSpUrU61WyMdzxD4f
X-Proofpoint-GUID: B2mr_ii5U3qw3KuGSpUrU61WyMdzxD4f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

On 26-12-08 17:03:42, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.
> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

With the comment from Konrad addressed, this looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
