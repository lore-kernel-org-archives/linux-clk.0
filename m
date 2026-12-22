Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940131;
	b=4mkc79xJHnBv66UyItWnWETTHKp9+FEB54REXgBSiPiLEZXq9aSuyiOFdIvqoXVGH56V
	 Svbu+iXMHLEGN4rXvnYFlNWox/oTUjOQebQQD+G+pcU72AFvckUxWh5IlaU9OsfvFlMEj
	 yXKuWZr5fdeGTYqtY9jOOv2HSRZaMqwjDAT26jzbhI+5Y8Wswcg0swejOa2eWhoEIznso
	 ZA5y8nQiTwHjVH45AH9fnc4oWc9YovvjrAnzpJI5Oro1MM+O2UnMbMm5SzB1JdD/K93AJ
	 7iFjN/G8WiS3DxikB98t4brt3+9ujululaPJ+6wmDbx8ZZ19DxGW83m+u1pQCh+1ipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940131;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=LC/AZCo8mH2WbZ8oGqddUDtg2gnREMUgoQATSahggPY=;
	b=4GO6mwvZLBTJObUKw+pEUXSx+8Tm0SPwaZr8DxEDfWjRcAgZa5pnu+mBNbPwE2AkLSCL
	 dsV3VnjOOJwIKoE033xd1X/EBZo5jsCd8i1o4GayqnBY7FpfPxC43t0e+qr/97KCFqcFE
	 7fm5bfPdh1i9EFEoZde2fBBW0s8arxtrl98AJVpARbs1xkue7iJokL+kQdsCQjZK/IPxs
	 u/nwS1BpzjUAkhUgxZ1B707NyjDhRc+F09r38Js7E67MITPjaJsSvooTNFTyfW2cgYKTa
	 bZa4ifubABwvgFfUCzJYfc9WMjQnWPER6RecmP6IUG5OuzWmigvbps55SAWhCC1NvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=utDMAXlm;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED1F606A339
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED1F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=utDMAXlm
DKIM2-Signature:  i=1; m=1; t=1797940127;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:DG9G4a5uZ5C625N0rLvmfuBxulZi
   Vo+3irkrlOJRF9rukUSoWNHISeu3uhRaa/v/QzRdXaV7O+SIpd2kR24RwzzQ6+xGQaVzByKHZP0
   hiBE+QmD6C2ech1b4wVwG+JY4jdutEej0BHkEGJbe1Z6O078F5GnkVsdM2IzloJ4gPoaiEcAsxZ
   HbIDsFjGX1JHK7drsssqPI+hSj5qD3P3lNB6Ld406TPwI55/58bEUJLRNLlnPsemlnBMpV4wxLE
   Er0D13JibBs2REuF90aex3emFF1D2RwquXHHB9jeEHajWxPm+bwqUtrXkpjJcTzv/h5Ya9JhLjF
   rm4SZzP5aUoHLQ==;
Message-Instance:  m=1;
 h=sha256:
   y69AvoxafdYpyxihypfkZ+0CF5ZJzCHG0oB4hoLdkQU=:
   17NhsKOnoCJa8nYbqU7tNaK0GfDqW/nmU35NnvAvrDQ=,
  sha512:
   qdWyoz1HcsZRe0bjgIDYBod6PSSLQerzoP3NVk/EIFqT7TgO5zkfoR+uCiG/z3/NWHfNiyk5W9s8e5hv38W1og==:
   1JosPwjEsOr9hIYvweH5M4tEhurDGKaqXU0gUZaup75pfrPDKbD9hEtjsN2dGz7BBUxn63jZNE+Ol5/MJMGtOg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797940098; x=1798544898; i=markus.elfring@web.de;
	bh=LC/AZCo8mH2WbZ8oGqddUDtg2gnREMUgoQATSahggPY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=utDMAXlmUoXTEMYRSlpv5VxE0I1xPetAg/cX7DCqRTlcDxLQWt9lb0MUIKD3+M8J
	 8JQGiU7B5T/SWzTaeddslumu2vcWoeRNicDgLfrq7WhMR4sKyTqRAp23K8r8nFvFX
	 CDyuzNnlBsKOA0q4Qjav6YisMSRyRDD9rRlde7jBCWgc5C/sKbjcIQ5lI7h9yeZG9
	 Psd7d59TWRGtDyY7eYIF8rfXRIxCSNLGrQmEPZO7S5ybf56GzAUnLM//fgbmCs4EW
	 vLGNA1kN3IqqGFJ3My+6zd4K3nPKunLMItBeElReMr6UhXwA6SGMHePt9DFusUVuM
	 eQA225uHsTqnAMIp4w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MPKFF-1y16g03AQ1-00IAG1; Tue, 22
 Dec 2026 12:48:17 +0100
Message-ID: <ecd4323e-3dce-4f60-82aa-49ba50302086@web.de>
Date: Tue, 22 Dec 2026 12:48:07 +0100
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
To: Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, Brian Masney <bmasney+clk@redhat.com>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>
Cc: Biju Das <biju.das.au@gmail.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261222-xspi_rzg3l-v1-4-0dce0df2eb7d@bp.renesas.com>
Subject: Re: [PATCH 4/6] pinctrl: renesas: rzg2l: Add XSPI output enable
 control for RZ/G3L
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261222-xspi_rzg3l-v1-4-0dce0df2eb7d@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JyBvLOKegT8kgLOKedcno1aHPnDhkSGA4pJESy6TSiD55XpXyV9
 NrptfWv8NJGhrquKrDtvRpSsdJaMho0sy/oPSpO2MAUqC7jko2ibj2C/mZDb1/c8a9P5b9u
 icuuht75utXiU0NcNlSSDplyh06gxyZBZ9efO1euMhCKTisARzRGvnPzIRrQQqUVoSgUwVg
 /D9nc/yZGTcwcNotHyRfA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kMRlAEnUyJc=;JdaNSj0RghDt4n7w30ZF86Mcb+6
 XcMJnMkBGPBw0jU2n34GLflAr3uRAfv6hRAfzc46C2aORwC49HHKzdQbs8JY62pXIfUG351xP
 b8MZgN0iDHBNuTOFIDMrU7Vd8JmR7xaMYcaYDN2xCUPNTxeF2xagUt+Px6msYn1xNejFFS3k9
 MP5Q1Dr3bvyW+o8NcLlCTq585qYOaim3Z7teMBZmef8/VCanUNTFq3BI6maObQudyRRCY4Ycb
 Rrs3FmPm3zqiKMFtHBQl/EKskhrPJJQ6un/3ZpidvO3AuVWWl/TP1RQikFajIf3CDxEpm1wue
 Nwvj5FYMQMYm3coomHPBsxsCY+GlPNeG1NHnZAUI+xPomSWJPJYytf5n2S5Dw3P30u1m0QqkP
 qgYZvUsjRUdnMzKynIAlNdEh66Tqgi1ZumUAG7kUy70dvj8RloS7ME1We1xOe6hTMJ2eFeTxw
 gpKFtMHUDkG5hqHkedYRn5RIE9aYMqGD5eBAvEvitTLdPdXeJBsX66hNfCrNnwL3XFPs0VhL8
 yNDkps61SM8CO051KpFPgP4BGR/cKrlV7P4drM75doY4NAQfM82bCI1E6rBbb/xgJkJ/fjgr8
 Kq8t9boXAYEtdohzRnPxRaPwAev3O2j50DO4Kp5WDcMfbEMJwW+b2DYBB1j89MMPYeadCOrzR
 Ugr8DxlvUUQLFByoiHyxe5OdZfxjcT7Jd9HiLaZQP2cSUa247EnHN83eLiw+r2gWQjbcl5+oD
 H+8ua039XKT3B8MEKDGAfJWT85GMyokTZolTdKkx0V8STB20A/AankIQuEcgqu9tpowliD4qc
 ZCCEbVjx2aMH1vWre1fRudKqUD0JtpVeCy50QFfSAF9kFWWK1Mbk8a8D2/VvyRQ4BJ5ai8XYS
 mf6eNTL7Yy2QKKBkji56dh3+QiYMBzdX0947Jyiqenajn6Y+xWUA8r3ZJ37JgZxeVPl3yqLoj
 EjEHu7Iio4Dwl+n/7lObZU2dW+KOBfQhuKcR/E4GoSgEHx7qbxv639UJCeuSU7OXrEKQk4xZW
 Oi5yI5fLR3ifaJCX0i3rtmqbRaS+oj5Czz1j5p2IQ3bUDe6S0zZM1E/Ra6OxNM/O5Ka7jyxuW
 asydpQ2OMzHKlZ+FYhRj8FRJgzTrwBNKA4QhJGxD/xc9ZYzxRKuezNlK1AAMRPBxG0wRO7Yy3
 55cIkHhL32dXgPyWFQEcbmScdDfBYr4NZyyscZ/SiIthR+yd6Y0lfey/TEhn2x5oHze/F/iyt
 NKyj/e+vOqgux5WyFKO2d0x1zufDVqEhA5GORbfvGRD/AMusE27Uwy6Gre5NpVTFsCsvTZ0SM
 45IfOp0U2fQFF7r6v3Jh7d712yNi5TYQo8LgBAgzbKH8qBjZbQyJchtMhlcTf052SFJ1a3Yml
 wFLFOVXAQEGu3lzkAyI7kbutgUAct0O62Nc7ALsoUeLOGJGK5fnDVZJxqRiqoXsqt4OcRR7TM
 lluYjuaxME4GSIcZtoYzueD7Yz9l+jNyuo7WE+y9jsHelqse77tUOkMmGWpENQqbTPZywmLr/
 OZwvifl/L19hE8L7fQkPRVSqOwoDGqswWeTr7LbqZDUdbxxdz6NtJd4RLXSsJ1czQkQhr/2jt
 00CQoY+ZOKA/t1pbGawHqKEA51lJ13Y86FtH+YXmKFZbiB67ZUC1tsu9XEmxej0Avkm/PPpiy
 1DmfrGSSJVVVcGmEys9qN/wcCvrQvd/E9Q0G8CNksqhP/+VtJSCOfBAYwahk18bqiV0r/iC6n
 zeMNBgwgsWdtIp3/GZ+N6Z2/YMBPDfkZF3f1zc7yrrOFbK7JF80jX0HNVzegASUkUISfLfRNn
 PMZaHE1MWUAMOyUsFSvSMlRIuwX0+UPr5ZMMRwwqhjouYKHuavGy9OXmjVqujW3csnNpOQN5/
 CwPr0g5gcymWDTKlOEnjDPi3y0uyx7Lmbw5fRipjwQqxQtEvRe0SKIIM/E9KFhswuFKt2mn1M
 ioDawtiUbcsdjoDaO8Y6BCrzlLgUeTy4pLh4TeJmFU7aOsiu+AL59apRqteAJvLCGkHFWclpI
 TmRml7BklFK/9s5tyFlS35SBJKXff1VMNgtgCO3y8TxZ+OW4fQpIaJPm8BqpaO+A1iQqKJ4X5
 fHf+bdnA+kb1+dLqQfSaNOwVQ4QRyyDEs5/hDrob2Qk3HiL46GesY4OhQLvuEGeOTi4s8ibJn
 BSQjqCaviCuSjJwBw2HzPhFH3LAQZvV+Rosb5ggWkaDTbqSdug1YW1fodz34g7evQ8cn3UNuf
 floEDZYNpQqBf2BGfc/dDVZlMFac3oo+tbtMwExcylvtmMJAEKpZnhBUKjqycE/vikdWYz0af
 hBvn5XNAIGfdk2T4pPyhcyuAaweli//rYr+XqFbQrfHYBePbryIubZYhsx13SqYOWi+C0yNWt
 OMKlLAKymtJ58UI+eeGCvDu1WRr57k+LB8siTpES3lbMB+OXH/mEzxtAbL67WxpQFx6Ad2WRR
 OaHSFL3UweuGewD5H0suGI/LCegZANuhif1KnUrkoRBeWxG9WxlitGA9mbjDTywTcWx9XxjTE
 Ufo+fBMl8YT9WMzjJwk9ZjrnwLcbkNxt7tYFoc3xdKwyfEpU/xAcOY+rU6/zxdSNunKdMbbun
 ksbzoU5ndI+z8lmkMMKTrd/7DBNXgzY/KXcEAm1adrXvGwWPN29dcDoxxY8lq+NrGR8MUqrGP
 Q/gVdD9O0/os/A2hFsJhbwjipoOysALT6YcAhLnzWX86m1RByWB538l+QyzR1EYxqVrh20FaV
 GIwj1ZJ1I5+MG1hGseAc9OgGwSY8YkIxjo+zesZXB2n7BYooJwTXRa3Q+FNC2AjK48jJXd7j2
 Q11VCn/taWuz3FvDC8dsCzgPe/ecK5HCL7c56upYhStF9jC5mcvPPAGNpAbFIB4sE0spunI8b
 GH1+zVQ9c8nNoDwZn+ZXJLBnfgSn8OopFzaICUtKT0GknXRZ06KIQWa20R/y4f27Cc4++upmM
 FmaipcjvzdMEjrFe/dQzwwS2hKRF72Y81ehoetx2CoiTcolVnPKGgOncowqz9axweuqWI7CBY
 1/381iOGbpPjG7aJaCa3Z66xY6YmoIWuJmFPGeZ4DoCxWHw0IVuaFe0Lpy1Bma+cIucs4oNVO
 DVCau4Xad7E/vPdBYhFdE1Uy4uE40IRgFPfQomFOvZ0Iu2uxnq3P2s7ZeWdX63gfVHTwGFbb3
 TXsCKrgJbJ0LQ1gn8Oc0KwmOOKkCek4Dv2V5rDovgz95FEUiMroIgsfEna+x/3e3jzWtWwvDg
 0/gK4wwaNCVjrd7vWIIfcc9M0iAv+p8iToWQc15ZIq0JqMBAkSwErf4XC2LWSE+XL3G+zOdda
 GfqtBaJ1WVImjqYxVODizI+89u5MBEnlNLcU3gWOEtQ+yfB9vmLKnHuZWmrYl8E8ezZV+fqcW
 gqt+hHbCatBU92b9SL/KH3SN6NWmLSh3pd7gq96BcjHbDB3JYcfrfdIr54qNmxST+9AWActLe
 bWgNdwwijviZm09blpWHTy5j/+HKQ9TowCpzazKaE+ffvpkq1tQrNo1LofzG49vge68EFzq7X
 mU3gNGOK+L1spgfcNw6FCOCDH+uuUVmJwDCwh5MUN/kwILGwpMbu9OFmhEFPak9JlmwYjEZqV
 qFR+T5FnMS2IbfE1m+q/MogGsVEsdDJzpYjvheMhzroEQ4iyeHrp0eVPmnRpF2ss2a8IAiR5V
 8op0YCmEruT4juZqgrm1/AHhgcmSIYpKTbr08z6nEAKYkgbuDWwIRdI/O+i7YaWVs3sRRdHys
 A/A8NYHo6DFPI77+6bfDmWPFu/6aWRUnajrog9QwuYt8cidOUBL4xZ9UTpfNHh4NnMQ6sleDQ
 PEBCzH2QJtYrfuAoy8oM/wmSRp4xmSqYvedC7s13VtYeUGS14bGhgHxDpCTpyXu3HY8S5D5cm
 bOLj0NqHs/9pSSRlI1064uEVdfIL7sbCH12501p0j/BIXfP/dkj6rzsSZscFTMMGngqJQFZVh
 gHcWCR2oItdP7UoTDPLAfP7bL84767EVHtSahFq/b3x4c6QZKqAAK01xYoqEXcmRbVo5rQgK4
 nuVh4BgOHTIJS+4aNh7hlyZovXV2whpNK8wPK/fmhn4a0dQB5+isnfFliTk4YQxvgpqO6qDQV
 c/HoK2yK2jXHGcM6uTZF617wJscQ7SmpiFxgt45rjAXqVLAsJrFplysDuyLijii1LqilnjNv2
 SL6GZMDdCZnegDvtX5fHkytDez03fDrGjoGcqdhEsV2xu9ndJg6VbfpdEAYRDZCW1kyNxX/5b
 ATRYyoShJ6DZMP9p1yPCcKMmNnTVeKI7kCIzToSvwpZ1/1ct3JcZ16l5z+3TnviEoDVWMq5ik
 axLHwP3R9qReapXxlHlh/Irfx+CzAA7MIFsVqoB/PtwKEI8QRfC01vqwl0fzl9gv/5bPZSg4b
 pkMMt/TCuBMm4UGItSSFowHGA8O12CtxKfQ5yzCMZLS0LpGbYVjGu1EQEw7/eLzDdwqbcT8Ob
 MyyB3TUmNwFgnhkp6NeIbc40fRdHFJkaD5kgwC2tEKp8Xv56WvplKVAZ9AFbdawTKNSHvPwVO
 SWQSyYBC96SZkFRzzRX3b/1JBjaOyVxWu9yJvlbmsxYjTm887xVtON+lttL2jVnq2UqjTLY1D
 Nr24CKvao5ibpTBsvP2qMWXISF9SDGcRV024Gm9RfeWOUMlvxdHvp7LxMyMyWVH/ycq91O6Cx
 gfjXrM9NOO40dBVJKHkl/WQS8n5nrg8FIcKBU2bMIMqDnW31iETjYz78NPb2S8VnqE8VRYRCI
 jNM4aGpnh7VY9NhEnchGWFKxN/FKBgd0TD/zpt13HVEBo9kfw8etBJJlrYL9/sZVQHHab0nJu
 gD3K35uyXitq/T0Kz1E4A7fUTg8iJ1pBZtMnf3P2AQktgJJ9g3WMYHc1n6mAtT4C67zAgKu6a
 eUGPBwWcvoGv86AOzeo+Vbee5QKFR0ediGQxc9OkS1EBEOV9Ohh+ckeV5TYps5xWXpQfrOIB7
 zXVRaFlnEseXckXADfpnMPUciG2F/soeDrbHUGoY2GAfQTL+lswpvufVFNTGhetXlw9OVwYUo
 qRMHAaSGCqwXh+G4u/nGNC8JbIcMPxxrt8z7H1xaDIcfRTQrJQYjniwy08I3e60pyeyYSdMvJ
 SF3Pu7oAj3OHCgetRM100VK8ZPLpP70B2244uOniDT5Y1WfcSh2fxFl0B0LawhUYZMxOZ2RK5
 i8jzJqPlMRzjheEf7T0zCQcEh/FGRhueySXGS+A7DiMRImuhUA8zjdfSdrXSknzZyLzTyOH8s
 C0LagcLFJHIdykRdmfHynEnXDizYP29H0WeFOA45bOorEfEEPIrXDbagKXQOXX7DQfB/z07pO
 Amj6UoUWRPNGYt6qhgiHEaKhdAau9ytd/YdwvMwCFC9RuH2wWeBlhQsp0YYIduAeJpXiSXDEC
 CHmCKEfuarqsMdaoxiXP7WKWg6z3tosJ31ZONJ7jvrTy4aLnCTy6annj3g9sKCW0ugeBfUjUz
 8v7odJ5cB74KenEBj1IWSwpyYBemkyQc6ietXZfv8mO7PCHu+2WmzqfC9Uxqn6rwe4WoDHvy7
 e7OeiZsYQGgGpKdxjTqRcdMn4V4DLrynt+LFmDUFcO5bX1j+UmCDUPK/jtXRI5MgpfrJHh0h2
 y4372WhIrIPMDXM2FYc0ivR5AaQG7OYn7BuSA8K7fB/5i1pI1zRkSnXJSr8taa4w8qNvYjKXK
 /rQZLXfkQULZABm9jhToOq0VgDtpPx/Phc0+bvNcvAe4/WQmQwPDxHLzBoZoha9MlLyq/kFws
 LRevyfGNx1gDJXl4K8DrVp4qz8HMeCNou+Tu8Nr0lLwOfEE/pzCmqVK4jhwOOzMX/EgzgVcqo
 4NTq6ZIEvHTXRA9uOkSjQRkcTbwZm63taG64bwCw6DOO4QPygiD9ZbLhqUwcgNP/JKO11izFq
 pqtj4nOH/stHSv9CpobggXfrOdKv0KodHZr1Rfd0bQxwvTDSD1lxqMqlY9Tzbu8YkT/dnTNgb
 wlBC8IDusZnuD1uDzUvpWWypNu5/Xr8dYGDfxH1jM77H9J6BBo1GoGvCcAvV53YhHcmWc4pUW
 5Wrj2kPt1cMO1P+zO+9IpzbkFUq2sC8eulOw4Dp1yqhcU7qbYBsQBxqx0DZn9lKpFiAc21WBn
 eJc5CtF4dnzsWUx6MSqvPlIJR+9KxOYwGHjXcyfNXIBHy+/4Sk0OnOmcBb94cV1OQS8hyjvfV
 1v7jG4WCgMKrwNmf0AU+BnP6YXaq1CRvEwiCjsfh2iNOzz2doguRUQ5ELyuj56rqHWsxN9hBr
 DgZk5WC3dp16bEJK3Gkppr64uhP6skBaQSjZq5MPVTYvxX6+jsvgefvlFSxPirVnRu/L0dEVT
 aogZX8Q2d99z/hHwghejLJkr45LU/H56a9wxdECJwEjANEcn0LgyTZ29q55+NwRurRTHdxM/k
 FlYOGVl9gJGW7DIAY/2vj8PGHZBeamulykAlhSW/l4vFfYVcfUlm6jXq28TkObYeH1X7puH7b
 AWJyQFq+FH2t12Arveq0ZCHKl10CyATc6weH8dCNScF0t6MHFaAzhrODo6ROtrFf7ezp/b1w5
 2cGHyPWtNR/4JpRs94A4t9bNpS4+nqSknydpBatHoonFFZKhUNvID18KW/3hs0ROPaQhF9Rl1
 XYi44M+t0aAsBGQpq0GNEueA0i9WDPdaNfYayi4wKuU3vrciLTChZ+wveiI1gS1zvIawMgJ6y
 DVOenBZMoE0tetLX5+vC5vaBJ5yelXhv0Wk2Wm7XhwSuIRmQFh3PCtCJjNxcaoCIifgSmPIqA
 7GlR/+DC9h8+4GeBI7/2sTWRiqb7dgXcNKBYdppBx4RX6CnoRR/HPdiufQzCISzXnlnBP713A
 YW1gGXy+MfcBfgI+J4I69xeo0T7ZQgV4hmCyDfr1KVnWuhDaIsjB9kY7b2/8OSNQq4zL+k9q8
 B90aPk/vJdp/RA8vYY5Ax06tKD8CE5ujk5us/wXUEeB+nxFovrnLlmhN43oXZnlpiCf0Kcils
 Q8jKrgMD2W9KMG0rC21vTvQeCqCXv6ja+k+0EiYfFR1dsLhXG/Sffr+HcHDetgsc0dHKbLXZn
 kryHFdv/AjnIOlDFr2gTidBKF+rAe6XL823HuBr2S5bDS4YMN/5gcbQC+14dcRxidoBO6MDF1
 5b550z3LFw1iUDj5NrKupz3OVFSM8U4EZm1ObQeD1FVADG9Ttmw5eH8qWxOQZ/OPQBK186g53
 4spAKTCnVTYoMV2w3qVYmQSFeiFp5O4wlHGybTOT0gtIpgi0z6DCOrfDhSatlqeWNw73u4kDb
 FuiO7jnxh5XGnyoUDyy/O4is

=E2=80=A6
> +++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
=E2=80=A6
> @@ -1449,9 +1555,29 @@ static int rzg2l_write_oen(struct rzg2l_pinctrl *=
pctrl, unsigned int _pin, u8 oe
=E2=80=A6
> +		raw_spin_lock_irqsave(&pctrl->lock, flags);
> +		val =3D readb(pctrl->base + xspi_oen);
=E2=80=A6
> +		writeb(val, pctrl->base + xspi_oen);
> +		raw_spin_unlock_irqrestore(&pctrl->lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(raw_spinlock_irqsave, &pctrl->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L594-L597

Regards,
Markus
