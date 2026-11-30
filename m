Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052890;
	b=aynPKtq+ikuPNxApN1ATX7oA/fCImMeihOcXm6zC1iZmjdPNhWYGKpepp7thtX/rGML7
	 nHw5tpM07QiLf+qh+TTccYD4G5xjypE70M/u8m9G9J/AGItn/p5bVOUiORZsR2ic5vmPA
	 8Uy/nutAczKPjhq/LL9u4CxmdJJ4t6l911AyC9aJswLv+I19IBIIpepnOwU3/NXTe1nma
	 1tHW8aUD+4o/7BWDMH9DHo5j24d1HjpYtd45lEb65h8wrNhCcJWmL2/AAxHjnzpniJ6Lr
	 /1weT3OJ9hEpuO/H84ZTC505Fs/vXkn/Oj5wJkgmy/Of7zZcgJVT/1KVdtgN/FGAEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
	b=DZkQ+2CYVBjcwLr7Dfu8H032v3kF9M63sXF5L/UqwLzpr4NoD7GPQ9Gs47qNPYyspHvr
	 VLTFojJZg8yxgf78xh8/AXPJydpQM4aMyw4UchErcEmeYtQOBnhPPXJKEs4zEJpKHGb4e
	 o1nnZHQknqoavUPrDIUCtcutFgSh6xes9wF1OpyY0pNZtr0iTVddc6ZXhzbV+QGmZ3PLm
	 W8WETGk8+ZxRrB60lKv2Dp3nOGEIue2LeYXqY5WW5UiORYX8J/8cY02g4CMpQMxdzRj/e
	 XX2swBRcDHWvj8YY2XR+DcS0LttzHkQAm7ryQA1lMwIeAqebbd5gHS2baYJU+AyStSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8037606A33D
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8037606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HUK849084
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=; b=BqlbyE4qbysVpae1
	odxEc3Y+DxzjkPTYThY8sUJyDRbJ8cWBvGo53NFtlRAU4j2Ia34KNz2igxzXN2FV
	MMGhOpQYYGzgz+bIbhbFbjxOtxBW7+oKVqRfwmPh8EzEQQ+h678Peoj/dJ1aFqCN
	p4no1VClOxeU5pSANF0WkMzOUbVBicxocWOXDgphpc3TT4PfuT6yEqP+ukT3mRZU
	0ksow6fX+kcipboM6AIuBWJUWvTymV+aw954P3oYFwkA0BLn+OcWMPnK13S3Oaww
	BoUc6hhnRICeVIiMf2hgc28opN7OgZ51S3THh2JrHgy+cQHASlQtinwv0UukA4v0
	9vqEIw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1tvdx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 15:34:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so10256973eec.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 07:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052888; x=1796657688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=KB3DQJj2eAg88woHmn2a/XgIqDfxumCHbryKBZLzjLVxCiTo5ayEnXjMsthzGIP45W
         p8nLfrhoCrGiCUOg1fjmDEFdIcTbDxMUIv28Is/P+I9yJGE+IOhww/U3h5rp723Tz0B8
         xCAgGgDzuwTemX/XGhtLkz5tVu0stx4A5WSEwxKjFZdfmiYEN8eSvvuGN3sop4MKbMZ3
         2puTzqBPF5S1Api2bP57VnxIic6VJe2pcyPQ+jB4s2c+tmnmbJCf/iexPNvbj/LQC4a9
         E2b40rn7kYZwIaImb7KglMJjJ8/fKuIFjtcHTiEfeVHHaMcX8c14dMmmCXY4iJOxjQM3
         h+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052888; x=1796657688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=cthJS4bY5vzMRop7qKlFWueMRFUd0fa19oN3I5HDvOg7XyLENbpWiWkwISLSXBNHpW
         vE6sLg//8A3nJ923fMlP8tn1Wud+l+aFLtF6Shkr98WbaI3vo1aCw/XZUAoBVYy9XNh7
         gkNNdiyRbYiKiZrki8Ftrnx6N70w7rJtN4pSPHC5xcRnBTj1n2or9CJGeTK3+ysxpy0l
         R/hPELRoR6YtslylkE3Zzt3/ATYLTZFBDgfeBlEBSc5TgfPO5+zWDvs0zDIHY3wty5KU
         ehHmn6NxjexKhHVnWKjSeuMSYqYi4uQc1bLBkiqOhIi5an9eYGFEaevdeu5i3W6XXR0C
         H3qA==
X-Forwarded-Encrypted: i=1; AL+hErGcKSLglVKwBa1JBT45v1+l46aX6D3a2E4+SdtxtQnkXbogcsDmQAl+W+jcNnuv98yUp7DPXx7/CIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F1udUzm0Zhe7LrR3TiZwW5aKYi/9gjVkcKWxQrktjGvR1XKXH
	5ZEZ2ePTJTUxTBMPRYWnv0NNtmjeDwU1qrOdrpi7WCYoXlCZDUzH/fT13wmXqA0WJJAiAO6z3qE
	l/QRPuJfJiOjKq4h6njpn0pljLhsffBOo8fvNg+1LkckT7ScnjdSJp9zF10n8gzY=
X-Gm-Gg: AZFdTZfZla9FnmarbwQeJV3eTgODp0PsrNucgrVe8viFepaQHryprh4j1JuJ9dyOo1B
	HMOHQBDSS53JAXKcCLrB2JcIm2ekFTuxtD1vtUZpqr1cThICgi93Iq7wECJ13ujyqSbL3T+Q6sv
	Wn85N+86vdoZwAC7Zr62EHK9dfnRLBnIzv8UWagAnlspTbHB9aAitG8is+bQc2LhZqZU8uDlCtl
	ixeaZKus5jZflT4MMNcWBwjyUZP9ugtmpuBKs2HMpjYbgGig815QgYEZjJAt0N9l+Rx/l2oCTMf
	vUSy6vDilGAuZ6eQbW4ADsBrjqjDCyzsiBi88cOmqLfyaRAPJD4p3eu0PfuA9NgQo4SiVK6qEwc
	jIk5UbDaIR6lJ2tBnz74Ak6QlRxkX+k2lsrsWwpDNtM489t82kTzX3ddrvyhxb3IB4Q==
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611876eec.6.1796052887875;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611844eec.6.1796052887402;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84900184eec.1.2026.11.30.07.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Mon, 30 Nov 2026 21:04:41 +0530
Message-Id: <20261130153441.3162255-2-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-2-112cfd63438d@oss.qualcomm.com> <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d9798 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_B38b-hU2ZEkF8qWUPsA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 5s7kCHt2pv6HBjIwOeeAIxDWckXEzhBD
X-Proofpoint-GUID: 5s7kCHt2pv6HBjIwOeeAIxDWckXEzhBD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX1Mg3hvO+vNr3
 DuV9LCg5SuwpSEkjdDpdtSVBg0caNfyMW1us1DOhbF1RykMd8WGKZnGimQTz2sJzr4yuXN38ybd
 Ct+dS+IGYDFb+cMiq0ZCnfPmSpnhMiLOvpbvvN+v87HMOujMHTnQtiwspp8eB06iVjoyySjQU09
 IMJoH5Oxcl8U2MSAVKKJpy519LmroJhKBaTl8R3nH0/excrid34j9EvoJzq+RMReEdXW3WmdQo9
 8n6pJnaz5B/2on8pvP4/Ze4xf5uCjQEokmJN1OtwKwJIDAuBZ3lXqIRXA9QnO/uv1VVXkW7bv18
 dzkwYGIyIaqjXVelFAYuzlJ+NOeuzv+Q68ZttHiu0VfwYXr4jS9AimPEa3zNQshaNLmdKHb/5LZ
 51dq2kiTDVhCHMKeIbP1l7Jh6rJC1DUPUuTeZfedxztHOI00makZfiAyrxmbd5ziS4ABVQYRP86
 nX8VnmOO3g0Y+wuUuKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXzzB8cvlNFSEA
 T/lL+N3JfX+XiBL/QUuPaDl47T9F1JFAHIyvagsIMy1bJIgZMHU8sm0ntz6LT/NBEX2K18RSd4O
 Zcf1qxKZbVnIzLHTUM3PMyQ/en3LDhw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1011 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:58:51AM +0100, Krzysztof Kozlowski wrote:
> So entire patch will need one more revision because of triviality in the
> binding... why not making applying tags correctly :/

Agreed. I will drop the incorrectly applied Prasad tags from both
patches in the next revision. There are no code changes.

Thanks,
Sarath
