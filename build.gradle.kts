plugins {
    kotlin("jvm") version "2.2.20"
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")
}

tasks {
    val runKotlinScript by registering(JavaExec::class) {
        classpath = sourceSets.main.get().runtimeClasspath
        mainClass = "NetworkRequestKt"
    }
}