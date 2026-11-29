Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946387;
	b=lOO3aJAZnxzUEcm2fXjfhn8aLKDjy0ln7FceLUvR+j7JkXS2iRWkY3MpvBiI+Q4A9s+j
	 LI52HqD1umrkaZMIUzx05obqg8/4MVqKlkHJbcD1oHQbJ9HYnGcmcnm+Mr8cRyTeC+URQ
	 cSSmnJ95H5lLA4vgjkOXQ5CCkageXc0pAnnU6BaaM4lXOUxemL3tYh39Soey+84k8FbSY
	 rcfziQuh1wbfnRjUV5/AfdR9Np6mL2ELQSZJKS70YsC9g1SKQn2sCHqmxhgdwMYLgAy8s
	 XcbjTfoz8NQuJnIUPqXhGB8/tz5m2ofD2J+5iw5714etkvZPux1r85FDemnntXJIXag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
	b=jXCMDZWoRQYmbBvuQxMxKHqQvrK6tCuiMq7QzIaG5bubzHqhLRY1vGZW4FeR7i6C/6MP
	 soX4Ss0/qDVJaxl2zU0nfJORp/2YKsVegq8OeosQZX27gAxqgRCB/rTqBtUEDBY2AgcI9
	 2tKxFu3ovVWo4SBtm0Eu5gw9/fDrOTc/P+mcbKdI5wu6Hxi+tQH1Cda2VrAkQpWZVfQQh
	 WCKM5/5B8oK7lSNDfPLs/wq5RZS9cAFzA6mxcd79uEwDS+y45kPUWqA4jGUs3uSZi9Sh+
	 UnzrS6BU6g/ukGflvIga8Xqd2urXcxM2HPdR5tMe0y8DL59HH1YvWODaNBwiqBnCqZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B0d6b/sR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk5Abz8a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F157606A325
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F157606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0d6b/sR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk5Abz8a
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4JGvA319161
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=; b=B0d6b/sRPPeNm3hk
	WSFr24GbY7JtIN53KZL7TvBkwPMkDFMjzG24NGI0KiFyyiBw5mVBJR1V+yygxnaw
	GSUWpOGROx24iLPxKw16rpF87y3F4eCiwjp/x/NDQntDr0ufES472bKRPV6s9EB4
	LEvtX1s6lvayPjQ4Oh1dyCaln96TVUdfHdj6uu0mYrsN9FTFIspRaa0uZrZrE4ci
	AixWHZIjQzotKPI8AhqMJmcjzEcMu0sMolulVgd40vmwAhvcdFOrRhNs62EPH13t
	0Fjxxae84PPtYJkgpSk9mfxlCNdHDusHdiqaBBgh3J5MNFqOo6Q3xX3C4ZEsOZOs
	aajquA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2tuf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:59:46 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212335e257so78453836d6.3
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:59:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946385; cv=none;
        d=google.com; s=arc-20260327;
        b=f1/KHxLRCEvNhcJg0rYhNFpZbGcVsqwQVg6x/xsiwju6GxzdwIs5Z7ZtmNrPc7W6rI
         yJD4YOT4rxTUnhl8g+Kq2yOKVcoOX1/IvVGfciPa+ODO6/KK+RkaKgogz/9HfyhDQ3Sz
         OksBA5R5pgOQBZce5bPxMGdjY7NTQ+LHFLUDWCJp7L59Z1psEnNXqAdGYEMo1x/guVWC
         USO3pOVL/rxofds71vaMehf+FwgFEXqTPyLZa73qDiPvSYW7yALEQyuGG+rnV56OG1uQ
         0d+1le+vudlLs9zIbzc5UpezfwxnXeo6tO5eGBk4kFpcfqNHmAa8xCbD0dnqAOoJtid6
         vgxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        fh=cIb7ZibNEGdbbmKhAF04Mc7km90lurBv3GypdjF67e4=;
        b=jxJH6bE5irSiTvhEjf27SMuB23RVOZBAtVp2N+5euF+St+Uz9rb/CKzijs/wgWaZ8J
         eJLsDmoL3Aq8/gdOmfbD7IeHTo7EdGGewWwrMLtDkUz5nn59L8TwZLxQ3lBp1vW+WcuB
         Q+oG9CnLa69MzrSPzshLvH4BprbGOc7zEeosF2iBpPQTfnVvuG0XbZRrbvZu1zmfm068
         npvtcQzwwscZZFIk59QVYAndet4/c43U+hjgd4PCUEVGZoOjfVrlUOtf0XONLok1MOWe
         7kxzScxbdf0LsybM02rvAwJ5nq9V2uJixPVKGPJwg1+K4EoQZETXftTf8sUItwjcqGH/
         HT0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795946385; x=1796551185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=Jk5Abz8ajmK7kA251N/RIh9bYJpqB99H7QxJ+bA/g1O6U9o7C1pbYIwJcdZHV6B+RQ
         NEOE7fYG9TH72ROVs/7vIUiPkSy28pCbMThnoQ2fZCW7GHUnlWClaPs3jd0I09+/rMlX
         EyOKKYdBER4ktjtnP50v5Jixr4XYqCWGHg3GeCgcS9InM/R8qVj1/GQGXra4zwe/qaFt
         FrxPsG64x88huqcah6wNPv+YcBM2fpPI54wlM0izg2FO9jBi2tFNIJY3eMIxDkrxkvhx
         ryYMBdbSVQU0RNLvFOXSjvZMhnZMBlt05howLsUY4+yozO8mb9Ac/vxFvc7Kcx/zdITM
         HeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946385; x=1796551185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=kcD0avw2bAT1e8p7y/gg2Wb5fhClYC9wqy+RrP9LMohF8ONJxCX//tTJ6ydctiQduT
         qaI1b+6rsZhVDzwLEgehi+MkpSRJ27ZH8TQtaYeIr3ialVQ0gymI83IAWj9YtOootGK0
         4vMxwir1w+/Zn/5wsa3Hc1ce8gD6idw8c8epgZyk9Sifh1WG2cOLYPVqTYMJPuJ5fY0q
         oEC8KMXAlJ3oIH7+b8MsV87T+P4tburYgeJm4mzA8PzJ3efm178TqwpUxZoviOLF/8LR
         E5qTZGWrQQ0Dbe97SFT5b+0ahrPSN0Ud3pq5fOuD1BnK/oK31yUyD6Kc8ipx/UWHWM9c
         MEAA==
X-Forwarded-Encrypted: i=1; AL+hErE3q+r/yg/QbabLSrR5EKlzVpOFgtpybo6fOIzzy4zckW0Wx2GsutDzIejzv+RvWyu44bt9gS7ZyRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ETaHcQZG8DsLMeVFsWwaip+OIA3+wTwngv2NjVn0SFtWIkT0R
	DPzTDd0vJAa+9KLbTcwU8sutWXD9TFWLbC1l6krrc9LpYN/mv8fr05mhIdx/0YuWJRfL4h9ChLB
	O/fwz36cuoy7JzAquD5ZSSLP9Do+gRJoF4qmX678cfMKGZ3WRdOYxNonqOR2HON+NyM7YP7E/9X
	liih/ZhVT4vFs+aMkCT09rgnjsNvPB/2X/+t0FJw==
X-Gm-Gg: AZFdTZeJJgEKAQnTEf+Ve0nctzz+AY81ZUe0qP26ZDIDDlsK/kto+7xK4QOp+zYy8W2
	GmiOtzJeJKGp+uQZSZXr0EjlP84jXL3qVBnjUzR+/s2KbWloP5GrulMSTnagQHrJpQ1AP3+4StQ
	aTvyWKkvjVVrnvRjg9EJQcqr7HW4Ggw56aFjiwsmbWWot7uXJc0hAlnt3HY0AWDnRGOVsPSoh/n
	qJT4hNmoEV+wAwn7A==
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id 6a1803df08f44-9219b0148c4mr107007366d6.49.1795946385435;
        Sun, 29 Nov 2026 01:59:45 -0800 (PST)
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id
 6a1803df08f44-9219b0148c4mr107007166d6.49.1795946385046; Sun, 29 Nov 2026
 01:59:45 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:29:34 +0530
X-Gm-Features: Aa3M54qPKfdvta5FjrhqB1dydEJc1xBmCshP5L8GEuja2xUh-lxiGTypLLpzEmY
Message-ID: <CAFR3w36dQ_qdPH-oj6z+E7zojK=51bWvoDQfHtocXuarhV1sTg@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] mailbox: convert RISC-V SBI MPXY to direct transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 5HxwNvVK3vb9tbKGE59ILamcZLKZSPbx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX8x3vpSeeJjQE
 o2YaFSV1jG1NqRzGYzA1uGcajkOZ/AiJHOiHGIHgAkMoX4OVztSOq3mWc3RYacIVSxAtQ9SMFB+
 grW2jkh6RTA9P3uP3I/lwy0B4KVzoxIrx9mfJFtjXqtCEvjuJXVL67Pj1Gp0d2hZSmrTcEnBXUd
 +/Rr/aw538SJ6icrWoJiXU6cd4wDrUX6RtikEW5B17YB/JQ/0w3lIeKnMpcvugwNJqE3+WRIo1F
 HnGZvtrB/7qERL5zk0mW1wqy9pzP5asV7sqbEVnavuNbXvhcCWjjdovCDVBl5PDnqKWsXBQQi8/
 jdk5tvNo3DLuloK8dCDBN6gupd0SX33xnB486xMsP8PpK8Oves/tCbMJCFd3o5vtVcAK0NHp+Qg
 6Yb5XVYK+7FsQ03bvTE3NBVnLagqrn3kr3tOlEdv0blMv6zOuMvQa34EYOnm964wIQzisFQDr3Y
 OSarNZe9+hTwUd9sBhQ==
X-Proofpoint-GUID: 5HxwNvVK3vb9tbKGE59ILamcZLKZSPbx
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0bf792 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=1WrXTrsCRSv6DQLbkZMA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX8C6gvY3pQLeP
 HaZZzedmWFleeas7qJQNtI0XYGHLyuRw7MvlD3ZAOfb4TypoPd/7NuG5tDpO+LMctzUqrjYQS78
 G+bcsZQaFuCcBgE5KxteQogcSQost9Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290039

On Mon, Nov 16, 2026 at 9:59=E2=80=AFAM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> From: Jassi Brar <jassisinghbrar@gmail.com>
>
> The MPXY controller completes RPMI requests synchronously in
> the caller's context, and the RPMI clients currently use the
> tx_block=3Dfalse plus knows_txdone retrofit.  That retrofit is
> tied to the single active_req slot and reports the wrong result
> when two CPUs send on the same channel.
>
> Advertise MBOX_CHAN_CAP_SYNC_ATOMIC for RPMI MPXY channels,
> implement send_data_sync() returning msg->error. Switch
> rpmi_mbox_send_message() to mbox_send_message_sync() and
> drop the mbox_client_txdone() side channel and the obsolete
> client flags.
>
> Co-developed-by: Anup Patel <anup.patel@oss.qualcomm.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
> ---
>  drivers/clk/clk-rpmi.c                        |  3 --
>  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |  3 --
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 29 +++++++++++++++++--
>  .../pmdomain/riscv/riscv-rpmi-device-power.c  |  3 --
>  include/linux/mailbox/riscv-rpmi-message.h    | 17 ++++-------
>  5 files changed, 33 insertions(+), 22 deletions(-)
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
