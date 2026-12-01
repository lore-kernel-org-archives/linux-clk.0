Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120161;
	b=rFbMk3LGrJcGgkTV1kq19Flq03JCFRn3YTxjPdGhcHP6gxJ6H/b3RHgTmVKDTVMzI0iu
	 oFV8VqMywhJaHGj+Zc/b4wz5ALghivwLHus9ynbJRhVDzR5AI/0MODD0Q5EFeD/zNaNEW
	 vpgWplE99GDOykys9jWK84YhU0p0Cqug3LGT0Hh0CMSasrFx3qTmDgMyvaurbhVs6OwLm
	 SJ6QD4slyRwzSZ0c9Zu+RsEdfeKCu7Dprqk03iX3ptkirVuTar7BNf8ow8DyNF505YOyT
	 rR/xXJpe9D+XZIK32z1cyF8cACn6mwCUGdiTwYE7kcfj7IfokohkbF/K5ZRJ//+1ydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
	b=mlYxbiNcXi+u+ZmI+afHx5cd/tFQknZgdL151TfZrGDyuJoC4MHl1mwimJAWzZMjqINY
	 bqAgtGwqbXN+69abn4xB2wP63u9eI6ta+358LE+FcgymP6/QMkZVwp/zpOcNmDS7iE0NZ
	 VjMHOGfqIPq0U4iIXimzNVSJ9NnWVNcl50qLN2CDIUpN1fDEiCe9GES8QWoP0UIFTtyjp
	 bRXb3oelFgb1BA4OkYnqoFDX4rwVr5uylEWwbZ5rjWizhnCYIThCPGh+M9GhJjQMPnadL
	 TFzdIiYrVH2cjTbXR7ZLREpjjg/4c46cHn/ufUJGYH7VzX3frXBmp7L3USvz/bYfBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349D606A331
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 10:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3349D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNRNSqz9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LQDT3573211
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 10:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=; b=F3RAvRIKMNaPAroL
	0PdbOJXYL6cadE2mlfKPDvKmYwmtgDUph9DMOlwB9/0SNCYD4pVTEicrlb/7L/gq
	xpBSJTOSHcALMs4hf6Px4pzsng+M3Jbv3RMPcZ5GLHh58gHFMDSh6VaSaDueFKcY
	+qOeLQ3KHG3bORZnj2DRW+bA5w/NIU8DX8/T18ndLs+tEa1d6ZnFSrLv4yJYAdD4
	7bG/TuhybpG7a7tkBT6tRMFBF73Dyle/hnuTEWGLOVtoys4j9ASxhA7DfnwZGr2a
	+jMh7aU9GVWhMrzC5k4/ML1FNlt0Y9feqJ802DLoioGL0iVV6mbjf33tYyXvmV8h
	wYFPYg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0he8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 10:16:00 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990758837bdso196003241.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 02:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120158; x=1796724958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=PNRNSqz9pB1VAorz/q84uNfxFLJvIdwNA+lt9sH5YCQ7gz5ARpS8bJOVFEvo6qpTBF
         no4l/j635WYSMDG5Hq9Y/D2yba5OqYYdZxvornN5rlBFM8DC1rZbolAv4op1yZ6uDl1S
         uuduoQI18S36xL1pwwO9BCjZZuNxkn7dgBx9gtLfwoquyhAfeuIqvJolpYOOn1smDAjH
         /zTG1tG5zjO7HzjIg3Nd1S9/8LATWLLIUMnfph0rja+K6+4DqwNU3B9Akvs6prAFf9p8
         9Yr8+OA6d6fbgmIpO5iI2kBWtm/a/QGC14oJQgwlyULBmXoggKaoZWH9IceakNijz6Kv
         NQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120158; x=1796724958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=kvi0gt7LXYDWx6lO8H70zwvO0P6mQwwhigombmpf9ETUGZUBPpMaYgzF0Wh4mdZVvH
         z/N6vfmYhjOdrLTg8ZpqJS2dwEUO+dEhGVCyMT+06uTTirNoBJJNOgd66cKzPQWnCkDf
         DbjuEn4bY529SJziYXDfvDvbiEIlO0Ran56aJSuVZe8c3lVx7LplpCvhoYmGwfJoFXRf
         DpNvFmCV6YwZ3aKUcuhk7FK1848yTjCs5XejkeYVkN8J4zK3q+UWVo+w3Dgv9RPwSGzm
         I+bIFIBERCXhbgcgL5OBu1cVpQ6xuflbqwDVdHJaLyrXfyS1Lyv96iZbUukea4OiDTit
         o2ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHw9VwgyLXxzGGJ+/F/NpC1x9tX5wnXzC0Wce5Ykw1NaVVKNXb7xE8h/MNVsfNnZfbCntYlyE+ReF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xRY9yY6a3YxxgSSfchMMdK2mS5TKuUd9LML1CMgAQlzPFKZul
	f8Jqbjc/ow5qNCZBMXLXvU+uLE5VD53f5+YbGQthwGPuhGVs2HtUgKOsp0h+9uczmdsxkAERbvh
	kKcstVjNqc7PBkgny4wf0sbQzPUY+e4x6wSyxJeOTZpmKyYvw+kaAqn+AmTnHLFQ=
X-Gm-Gg: AZFdTZfeL/O0ZJqik8s47HuQwDD+GEYxp+Z/lwJGnXPSWoAZV6vEdzHh2dYd+aFxIiZ
	58TRbxq+vSx6FpQQaKM9HU69PUyJE7SaTsT8Gqc+t1iFXT9vWphXBNVTU5wpXyG6vFLMHkeyUU6
	XLdXtdUFgQ+y04JsPrip4vHdhiibmfhgghXd4ZOhRw/cc7cGVNOFfQz1M9RDsWS7DyumIgW6aR6
	rlNh0gqI77pJmBEBay53m+Z4A8+qwdPp2gSUkgUsolUJg7dVRfczpTtC52sdDz5i6ZO3SpoHER1
	hLIDZK4FHz6LVbQiHXLNzgk1IK57784Lv9g2j+CE56RHYFFnLaVDez6GcfcgZABIxz1SwSgJdah
	MryZkUJlhWGePIQVhPpVXYWk1QMFL9x3ASaMuGkYn9zb+vbuPZqVIFVFCZ75+66mSz+a4yA==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496156e0c.1.1796120158242;
        Tue, 01 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496130e0c.1.1796120157710;
        Tue, 01 Dec 2026 02:15:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm8307759a12.7.2026.12.01.02.15.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:15:56 -0800 (PST)
Message-ID: <e6a3b908-3387-4fe2-bfc6-f762ef8a9ca0@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:15:53 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261116-sm7250-v15-0-6acbb232fef8@gmail.com>
 <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: A284iJygwUiG0w1We2-TwUFnPGYraBEz
X-Proofpoint-GUID: A284iJygwUiG0w1We2-TwUFnPGYraBEz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX6vyKBDcToYeC
 GZpn9X83Q/i1vc1mqXYA6LqLxGyBsg9iupV6zKOhj1Rz9kSS9OrVjS93O82zm79qeL6KwntL6sN
 J6naml42E9NuS5WPorxKK0qidBiatJR+TAQ74vZkSCaZc2yE4xYgbiXHzX63zpZ5D9V1XW3ZOd3
 9DEmMexsqvq9O3wqV33J++TcISXKPkVTwbA0kAkdCRjvVY2qXHIlOOF/NDBX7KNnNCAY9p8fvRb
 6pxy+6Kw+TORYscLH2nEIKDKc28RebDITUeW4Ak6ODQF0Y80H1ZecRzC6QM4HMPxNZ1hT+2lq1l
 pG/J7t0TLR8G0RuNp741WVm+8XY8tukYFUs9JJGvsAN8l4XIJWCWXrHgY+J6da/KoTZevcH4qRi
 174JtnNgnSlCwnEHotRDGpLyNayxhtXAmlnv9RGfeJj1V52tzm4dFfGNcGHpepn6VFMKtuqK+38
 QX6Nlt3XRKnTHzWL+2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX4rQUfkMzqfvf
 vZ+ugRRGG/4L3SO+tkQ2c77IpPDNg8VMkbSZnrdJd33dMDIb3eKxreIg9q82JUtlaiRFq0YGeww
 R2+MjuMMa4HXxNSpnzDGKnhwIpNJFkQ=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e9e60 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=IHLTdnNS0O4C5h_P0CcA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/16/26 6:33 AM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh
> hardware cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4
> maps to LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such as
> the 6+2 topology on SM7250 where the big cluster starts at logical CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent drivers
> like qcom-cpufreq-hw to fail or indefinitely defer probing via fw_devlink.
> 
> Address this by introducing a SoC descriptor structure (struct qcom_lmh_soc_data)
> and an explicit mapping table (struct qcom_lmh_node_map) associated with of_device_id
> match data. This encapsulates both the algorithm enable flags and the CPU-to-node
> mappings per compatible string.

Please re-wrap the commit messages at 72 chars.

The struct names you mentioned in there don't match the diff.

[...]

> +struct lmh_soc_data {
> +	uintptr_t flags;

This should be an unsigned int, since we need to carry a bitmask
and no longer need to make sure that it's compatible with the
match table's .data (which is a voidptr)


> +	const struct lmh_soc_map *map;
> +	size_t num_nodes;
> +};
> +
> +static const struct lmh_soc_map sdm845_map[] = {
> +	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
> +	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
> +};

Let's do "cluster_cpu04_map" or something like this

Konrad
