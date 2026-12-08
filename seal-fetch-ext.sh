#!/bin/sh
# Pre-fetch the ext/ jars H2's build tool (src/tools/org/h2/build) needs.
# BuildBase.downloadUsingMaven() hard-codes http://repo1.maven.org/maven2, which
# Maven Central now answers with "501 HTTPS Required"; it skips any jar already
# present in ext/, so fetching them over HTTPS here (checksums copied from
# Build.java) lets the unmodified build tool run.
set -e
EXT="${1:-h2/ext}"
REPO=https://repo1.maven.org/maven2
mkdir -p "$EXT"
fetch() {
    # $1 = target file name, $2 = repo path, $3 = sha1
    if [ ! -f "$EXT/$1" ]; then
        curl -fsSL --retry 5 -o "$EXT/$1" "$REPO/$2"
    fi
    echo "$3  $EXT/$1" | sha1sum -c -
}
fetch servlet-api-3.1.0.jar javax/servlet/javax.servlet-api/3.1.0/javax.servlet-api-3.1.0.jar 3cd63d075497751784b2fa84be59432f4905bf7c
fetch lucene-core-5.5.5.jar org/apache/lucene/lucene-core/5.5.5/lucene-core-5.5.5.jar c34bcd9274859dc07cfed2a935aaca90c4f4b861
fetch lucene-analyzers-common-5.5.5.jar org/apache/lucene/lucene-analyzers-common/5.5.5/lucene-analyzers-common-5.5.5.jar e6b3f5d1b33ed24da7eef0a72f8062bd4652700c
fetch lucene-queryparser-5.5.5.jar org/apache/lucene/lucene-queryparser/5.5.5/lucene-queryparser-5.5.5.jar 6c965eb5838a2ba58b0de0fd860a420dcda11937
fetch slf4j-api-1.6.0.jar org/slf4j/slf4j-api/1.6.0/slf4j-api-1.6.0.jar b353147a7d51fcfcd818d8aa6784839783db0915
fetch org.osgi.core-4.2.0.jar org/osgi/org.osgi.core/4.2.0/org.osgi.core-4.2.0.jar 66ab449ff3aa5c4adfc82c89025cc983b422eb95
fetch org.osgi.enterprise-4.2.0.jar org/osgi/org.osgi.enterprise/4.2.0/org.osgi.enterprise-4.2.0.jar 8634dcb0fc62196e820ed0f1062993c377f74972
fetch jts-core-1.15.0.jar org/locationtech/jts/jts-core/1.15.0/jts-core-1.15.0.jar 705981b7e25d05a76a3654e597dab6ba423eb79e
fetch junit-4.12.jar junit/junit/4.12/junit-4.12.jar 2973d150c0dc1fefe998f834810d68f278ea58ec
fetch asm-7.0.jar org/ow2/asm/asm/7.0/asm-7.0.jar d74d4ba0dee443f68fb2dcb7fcdb945a2cd89912
# test-time jars (Build.downloadTest)
fetch h2-1.2.127.jar com/h2database/h2/1.2.127/h2-1.2.127.jar 056e784c7cf009483366ab9cd8d21d02fe47031a
fetch postgresql-42.2.5.jre7.jar org/postgresql/postgresql/42.2.5.jre7/postgresql-42.2.5.jre7.jar ec74f6f7885b7e791f84c7219a97964e9d0121e4
fetch slf4j-nop-1.6.0.jar org/slf4j/slf4j-nop/1.6.0/slf4j-nop-1.6.0.jar 4da67bb4a6eea5dc273f99c50ad2333eadb46f86
