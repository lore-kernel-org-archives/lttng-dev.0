Received: from lists.lttng.org (lists.lttng.org [158.69.130.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBDA606A33E
	for <lttng-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.lttng.org header.i=@lists.lttng.org header.a=rsa-sha256 header.s=default header.b=RzClWPXm
ARC-Filter: OpenARC Filter v1.2.1 lists.lttng.org 4jfM6z07VLz20fT
ARC-Seal: i=1; d=lists.lttng.org; s=arc1; a=rsa-sha256; cv=none; t=1796178332;
	b=Mf7ONWb9DJHtiD6GsVnAnJK+S6Ukk7yq8CfMDDzmIHqOakWmQaBq+DP09u4+DCuLAZSY
	 WcSX2BLP9pH8BaNXZimSCZZvgmmh1vXuwwpaHGp0jjFn86xlLshyOvqx6yNArfvjLBt/C
	 gaVZr3Eu8rY3ghaWK7MrdYk9Oxp7Dbkc8yhaGDo+FXEJ0nWsZhcwYs5eWsIKsRsQapmZQ
	 BlMI74bKlmtMqqFF1M11bA03qp064Cto6pIFUmeKIW+aOXJDcMNNRh6IdxmP9vIusDVT2
	 YeYgoECtkgIoM6cQVHOaZh5VMMM4HJoYZcH+kKmoNSXmgNMBUaWLXov10TjAVr7v6dQ==
ARC-Message-Signature: i=1; d=lists.lttng.org; s=arc1; a=rsa-sha256;
	c=relaxed/simple; t=1796178332;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From:From;
	bh=04PJEV46S4yXr/XRQJMJUBdQfaybvPIQKsQpCQYN1lc=;
	b=F3nPxw0BVyF8H0SvopRGBPhhHn8s4PyKnxgG81SAFt5lQgMU1kpul5Op/ZYfFtzr+sRq
	 rUNbj4wkfM9j5R/gvREjT9CCdD2UJuErIxn7Nw+Jz4oYEtU3rI2+eSWRWUG66iTqwspx+
	 8vK3HDbZRzDzGZGrZY3TdFYN/p/En5Tk3bRaibGELgEEnxcy2N01zGP8/uhKAhJB+yccX
	 pl/X+B8WxiJECsqhTimvyG+H31dN3S8o7CJoSzqxomjR+AJRmT5JunKVHAcRHfUmUMLw8
	 z6W8zN9KIGA0oTyfhL8i5S9tiMbnW/byakf77qRUX65g/Vu8znbXVX1YObuoOQiKCEw==
ARC-Authentication-Results: i=1; lists.lttng.org; arc=none smtp.remote-ip="::1"
DKIM-Filter: OpenDKIM Filter v2.11.0 lists.lttng.org 4jfM6z07VLz20fT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lists.lttng.org;
	s=default; t=1796178332;
	bh=Q5tNha/OSOSG7r5qd5BsNm3fL9fFwrWHyjC6S/qEBpI=;
	h=Date:Subject:To:References:In-Reply-To:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=RzClWPXmXkpKBna5p1NqI1AjWCRLKDopQw1am1TuIcMb/xQcuMnS0l49kqgo/aVt7
	 8FRAJTPWYQLwVg1rcz7Xh941mFjCgUlkZaAb4ZVIyxrUfTwTM/ggM4wFtm7/3bZ4zp
	 tAuJXayYp6508z3JY33SeYPX/ROmCzkGSim1OFYrLiL0cd6VxgpMe3vgMB8/HHnUT9
	 DXym9g3FTPLoVwJD6UZMAq459YLXJcnP5JK8c3A7GqCxrdGWk4J2B3rO94vr8KIqNs
	 5QjdSvu30VZw+QvhJidrIav+14nzhA9E1aoE7fn9RZ1W1vHSvpoiaEjM72DSpNcobE
	 ibB0ZXw6+mGZQ==
Received: from lists-lttng01.efficios.com (localhost [IPv6:::1])
	by lists.lttng.org (Postfix) with ESMTP id 4jfM6z07VLz20fT;
	Tue,  1 Dec 2026 21:25:30 -0500 (EST)
ARC-Filter: OpenARC Filter v1.2.1 lists.lttng.org 4jfM6w6yz5z20Js
DKIM-Filter: OpenDKIM Filter v2.11.0 lists.lttng.org 4jfM6w6yz5z20Js
Received: from smtp.polymtl.ca (smtp.polymtl.ca [132.207.4.11])
 by lists.lttng.org (Postfix) with ESMTPS id 4jfM6w6yz5z20Js
 for <lttng-dev@lists.lttng.org>; Tue,  1 Dec 2026 21:25:28 -0500 (EST)
Received: from simark.ca (simark.ca [158.69.221.121]) (authenticated bits=0)
 by smtp.polymtl.ca (8.14.7/8.14.7) with ESMTP id 6B22PL70108035
 (version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT); 
 Tue, 1 Dec 2026 21:25:26 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.polymtl.ca 6B22PL70108035
Received: by simark.ca (Postfix) id 64E941E023;
 Tue, 01 Dec 2026 21:25:21 -0500 (EST)
Message-ID: <cad059ab-340b-4394-9e20-0f227e36f877@polymtl.ca>
Date: Tue, 1 Dec 2026 21:25:21 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_Babeltrace_2=2E1=3A_filter=2Elttng-utils=2Edebug-in?=
 =?UTF-8?Q?fo_aborts_unless_event_class_IDs_are_0=E2=80=A6n-1?=
To: "Moessbauer, Felix" <felix.moessbauer@siemens.com>,
 "Moessbauer, Felix via lttng-dev" <lttng-dev@lists.lttng.org>
References: <3099987ad95e28e63dc6b0ddd6776fb967c887da.camel@siemens.com>
Content-Language: fr
In-Reply-To: <3099987ad95e28e63dc6b0ddd6776fb967c887da.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Poly-FromMTA: (simark.ca [158.69.221.121]) at Wed, 2 Dec 2026 02:25:21 +0000
X-BeenThere: lttng-dev@lists.lttng.org
X-Mailman-Version: 2.1.39
Precedence: list
List-Id: LTTng development list <lttng-dev.lists.lttng.org>
List-Archive: <https://lists.lttng.org/pipermail/lttng-dev>
List-Post: <mailto:lttng-dev@lists.lttng.org>
List-Help: <mailto:lttng-dev-request@lists.lttng.org?subject=help>
List-Subscribe: <https://lists.lttng.org/cgi-bin/mailman/listinfo/lttng-dev>, 
 <mailto:lttng-dev-request@lists.lttng.org?subject=subscribe>
From: Simon Marchi via lttng-dev <lttng-dev@lists.lttng.org>
Reply-To: Simon Marchi <simon.marchi@polymtl.ca>
Sender: "lttng-dev" <lttng-dev-bounces@lists.lttng.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/11/26 6:29 AM, Moessbauer, Felix via lttng-dev wrote:
> Hi,
> 
> I just stumbled upon the following bug in the Babeltrace 2.1
> filter.lttng-utils.debug-info plugin:
> 
> When passing a trace (e.g. an already pre-filtered one) with event
> classes with non sequential event ids, the plugin crashes with the
> following assertion:
> 
> plugins/lttng-utils/debug-info/trace-ir-mapping.hpp:246:
> borrow_metadata_maps_from_input_event_class(): Assertion
> `in_event_class' failed.
> 
> LTTng's own traces work, because LTTng numbers event classes 0...n in
> each stream class.
> 
> The cause is in src/plugins/lttng-utils/debug-info/trace-ir-metadata-
> copy.cpp, copy_stream_class_content() (around lines 442–447 on stable-
> 2.1), the loop over a stream class's event classes looks them up by ID
> using the loop index:
> ec_number = bt_stream_class_get_event_class_count(in_stream_class);
> for (ec_idx = 0; ec_idx < ec_number; ec_idx++) {
>     const bt_event_class *in_event_class =
>         bt_stream_class_borrow_event_class_by_id_const(in_stream_class,
> ec_idx);
>     out_event_class =
> trace_ir_mapping_borrow_mapped_event_class(ir_maps, in_event_class);
>     ...
> 
> A simple fix is to lookup the event class up by index:
> const bt_event_class *in_event_class =
>     bt_stream_class_borrow_event_class_by_index_const(in_stream_class,
> ec_idx);
> 
> 
> Best regards,
> Felix Moessbauer 

(sorry Felix, this is my 3rd attempt sending this)

Thanks for the report, fixed here:

https://git.efficios.com/?p=babeltrace.git;a=commit;h=206eb8bed8cf9d0942cc8379a77ba5d19819dc07

Simon
