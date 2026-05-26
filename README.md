# OFDM Communication System Using FFT/IFFT in MATLAB

## Project Overview

This project implements a complete Orthogonal Frequency Division Multiplexing (OFDM) communication system using FFT and IFFT in MATLAB.

The project demonstrates how modern wireless communication systems such as 4G LTE, 5G NR, and Wi-Fi use OFDM for high-speed and reliable data transmission.

The implementation includes:

* Random bit generation
* QPSK modulation and demodulation
* OFDM modulation using IFFT
* Cyclic Prefix insertion and removal
* AWGN channel simulation
* FFT-based OFDM demodulation
* BER calculation
* Constellation analysis
* Signal visualization after each processing stage

---

# Features

## Transmitter Section

* Random binary data generation
* QPSK modulation
* Serial-to-parallel conversion
* IFFT-based OFDM modulation
* Cyclic Prefix addition
* Parallel-to-serial conversion

## Channel Section

* AWGN noise channel simulation

## Receiver Section

* Serial-to-parallel conversion
* Cyclic Prefix removal
* FFT-based OFDM demodulation
* QPSK demodulation
* BER computation

## Visualization

* Input bit stream
* QPSK modulated waveform
* OFDM waveform after IFFT
* Frequency spectrum
* Signal with cyclic prefix
* Received noisy signal
* FFT recovered waveform
* BER visualization
* Constellation diagram

---

# Technologies Used

* MATLAB
* Digital Signal Processing (DSP)
* FFT/IFFT
* QPSK Modulation
* OFDM

---

# OFDM System Flow

```text
Random Data Generation
          ↓
QPSK Modulation
          ↓
Serial to Parallel Conversion
          ↓
IFFT (OFDM Modulation)
          ↓
Add Cyclic Prefix
          ↓
AWGN Channel
          ↓
Remove Cyclic Prefix
          ↓
FFT (OFDM Demodulation)
          ↓
QPSK Demodulation
          ↓
BER Calculation
```

---

# MATLAB Functions Used

| Function        | Purpose                       |
| --------------- | ----------------------------- |
| `randi()`       | Random bit generation         |
| `pskmod()`      | QPSK modulation               |
| `reshape()`     | Serial-to-parallel conversion |
| `ifft()`        | OFDM modulation               |
| `fft()`         | OFDM demodulation             |
| `awgn()`        | Noise channel simulation      |
| `pskdemod()`    | QPSK demodulation             |
| `biterr()`      | BER calculation               |
| `scatterplot()` | Constellation plotting        |
| `plot()`        | Signal visualization          |
| `stem()`        | Discrete signal plotting      |

---

# How to Run the Project

## Step 1

Open MATLAB.

## Step 2

Place the MATLAB project file in the current working directory.

## Step 3

Run the MATLAB script:

```matlab
run('ofdm_project.m')
```

## Step 4

Observe all generated waveforms and plots.

---

# Output Results

The project generates:

* Random input bit waveform
* QPSK constellation
* OFDM signal after IFFT
* Frequency spectrum
* Signal after cyclic prefix addition
* Received noisy signal
* FFT recovered signal
* BER output
* Final constellation diagram

---

# Applications of OFDM

* 4G LTE
* 5G NR
* Wi-Fi
* Digital Television
* Broadband Communication
* Satellite Communication
* Wireless Networks

---

# Advantages of OFDM

* High spectral efficiency
* High data rate
* Robust against multipath fading
* Reduced Inter Symbol Interference (ISI)
* Efficient implementation using FFT/IFFT

---

# Future Improvements

The project can be extended using:

* Rayleigh fading channel
* MIMO-OFDM
* Channel estimation
* Adaptive modulation
* 16-QAM and 64-QAM
* PAPR reduction techniques
* Synchronization algorithms
* Pilot insertion methods

---

# Example Output

## BER Performance

As SNR increases:

* Noise decreases
* BER decreases
* Communication quality improves

## Constellation Diagram

* Clean constellation points indicate better reception
* Spread constellation points indicate noise and distortion

---

# Educational Objectives

This project helps understand:

* FFT and IFFT operations
* OFDM transmitter and receiver design
* Digital modulation techniques
* Wireless communication concepts
* BER analysis
* Signal processing visualization

---

# Author

Developed as a MATLAB DSP/Communication Systems project for learning OFDM and FFT-based wireless communication systems.

---

# License

This project is open-source and can be used for:

* Academic projects
* Learning purposes
* DSP laboratory experiments
* Communication systems research
