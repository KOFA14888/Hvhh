#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Compiles GTBridge.java to smali (com/greentech/*.smali) using:
  tools.jar (javac 8 entry point) -> D8 -> baksmali (3.0.9, java -jar).
Stubs in stubs_src/ are compiled into a separate classpath folder and are NEVER
passed to D8, so no Winlator / AndroidX stub class ends up in the DEX or smali tree.

Usage: python3 compile_helper.py <fork_dir> <work_dir>
Paths to JDK/java, jars and smali tools can be overridden via env vars
(GT_JAVA, GT_TOOLS_JAR, GT_ANDROID_JAR, GT_D8_JAR, GT_LAMBDA_STUBS_JAR, GT_SMALI_DIR).
"""
import glob
import os
import shutil
import subprocess
import sys


def run(cmd, label):
    print("==", label, flush=True)
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if r.stdout.strip():
        print(r.stdout.strip(), flush=True)
    if r.returncode != 0:
        raise SystemExit("FAILED: " + label + " (exit %d)" % r.returncode)


def main():
    fork_dir = os.path.abspath(sys.argv[1])
    work = os.path.abspath(sys.argv[2])

    java = os.environ.get("GT_JAVA", "/tmp/jdk-test/jdk4py/java-runtime/bin/java")
    java_home_bin = os.path.dirname(java)
    # Use same JDK's javac if present, else tools.jar Main
    javac_jar = os.environ.get("GT_TOOLS_JAR", "/tmp/javac-test/package/tools.jar")
    android_jar = os.environ.get("GT_ANDROID_JAR", "/tmp/android-sdk/android-35-android.jar")
    d8_jar = os.environ.get("GT_D8_JAR", "/tmp/toolchain/d8.jar")
    lambda_jar = os.environ.get("GT_LAMBDA_STUBS_JAR", "/tmp/toolchain/core-lambda-stubs.jar")
    smali_tools_dir = os.environ.get("GT_SMALI_DIR", "/tmp/smali-bin/cyrus")

    d_stubs = os.path.join(work, "stub-classes")
    d_out = os.path.join(work, "javac-out")
    d_dex = os.path.join(work, "dex-out")
    d_smali = os.path.join(work, "smali-out")
    for d in (d_stubs, d_out, d_dex, d_smali):
        if os.path.exists(d):
            shutil.rmtree(d)
        os.makedirs(d)

    stub_srcs = sorted(glob.glob(os.path.join(fork_dir, "stubs_src", "**", "*.java"), recursive=True))
    java_srcs = sorted(glob.glob(os.path.join(fork_dir, "java_src", "**", "*.java"), recursive=True))

    run([java, "-cp", javac_jar, "com.sun.tools.javac.Main",
         "-source", "8", "-target", "8", "-encoding", "UTF-8",
         "-bootclasspath", android_jar, "-d", d_stubs] + stub_srcs, "Compile stubs")

    run([java, "-cp", javac_jar, "com.sun.tools.javac.Main",
         "-source", "8", "-target", "8", "-encoding", "UTF-8",
         "-bootclasspath", android_jar, "-classpath", lambda_jar + os.pathsep + d_stubs,
         "-d", d_out] + java_srcs, "Compile GTBridge.java")

    classes = sorted(glob.glob(os.path.join(d_out, "**", "*.class"), recursive=True))
    assert classes and all(os.path.relpath(c, d_out).startswith("com/greentech/") for c in classes), \
        "Only com/greentech classes may be passed to D8"

    run([java, "-cp", d8_jar, "com.android.tools.r8.D8",
         "--min-api", "26", "--lib", android_jar, "--classpath", d_stubs,
         "--output", d_dex] + classes, "D8 compile helper classes")

    run([java, "-jar", os.path.join(smali_tools_dir, "baksmali.jar"),
         "disassemble", os.path.join(d_dex, "classes.dex"), "-o", d_smali], "baksmali helper DEX")

    found = glob.glob(os.path.join(d_smali, "com", "greentech", "*.smali"))
    assert found, "No com/greentech smali produced"
    all_smali = glob.glob(os.path.join(d_smali, "**", "*.smali"), recursive=True)
    for s in all_smali:
        assert "/com/greentech/" in s, "Unexpected non-GTBridge smali generated: " + s

    dst = os.path.join(fork_dir, "smali_prebuilt", "com", "greentech")
    os.makedirs(dst, exist_ok=True)
    for old in glob.glob(os.path.join(dst, "*.smali")):
        os.remove(old)
    for s in found:
        shutil.copy2(s, os.path.join(dst, os.path.basename(s)))
    print("OK: %d prebuilt helper smali files copied to %s" % (len(found), dst), flush=True)


if __name__ == "__main__":
    main()
