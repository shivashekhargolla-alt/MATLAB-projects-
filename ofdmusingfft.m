
clc;
clear;
close all;

%% PARAMETERS
N = 64;                  % Number of OFDM subcarriers
cp_len = 16;             % Cyclic prefix length
numSymbols = 100;        % Number of OFDM symbols
M = 4;                   % QPSK
snr_db = 10;             % Single SNR for visualization

%% RANDOM DATA GENERATION
numBits = numSymbols * N * log2(M);
data = randi([0 1], numBits, 1);

%% QPSK MODULATION
modData = pskmod(data, M, pi/4, 'InputType', 'bit');

%% SERIAL TO PARALLEL
modDataMatrix = reshape(modData, N, []);

%% OFDM MODULATION USING IFFT
ifftData = ifft(modDataMatrix, N);

%% FREQUENCY SPECTRUM
freqSpec = abs(fft(ifftData(:,1)));

%% CYCLIC PREFIX ADDITION
cp = ifftData(end-cp_len+1:end, :);
ofdmSignal = [cp; ifftData];

%% SERIAL CONVERSION
txSignal = ofdmSignal(:);

%% AWGN CHANNEL
rxSignal = awgn(txSignal, snr_db, 'measured');

%% RECEIVER SIDE

%% PARALLEL CONVERSION
rxMatrix = reshape(rxSignal, N + cp_len, []);

%% REMOVE CYCLIC PREFIX
rxMatrix = rxMatrix(cp_len+1:end, :);

%% FFT OPERATION
fftData = fft(rxMatrix, N);

%% PARALLEL TO SERIAL
receivedSymbols = fftData(:);

%% QPSK DEMODULATION
demodData = pskdemod(receivedSymbols, M, pi/4, 'OutputType', 'bit');

%% BER CALCULATION
[numErrors, ber] = biterr(data, demodData);

fprintf('Total Bit Errors = %d', numErrors);
fprintf('Bit Error Rate = %f', ber);

%% ================= INDIVIDUAL WAVEFORMS =================

figure('Name','Random Input Bits');
stem(data(1:50),'filled');
grid on;
title('Random Input Bits');
xlabel('Bit Index');
ylabel('Bit Value');

figure('Name','QPSK Modulated Signal');
plot(real(modData(1:100)),'LineWidth',1.5);
grid on;
title('QPSK Modulated Signal');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Serial to Parallel Data');
plot(real(modDataMatrix(:,1)),'LineWidth',1.5);
grid on;
title('Serial to Parallel Data');
xlabel('Subcarrier Index');
ylabel('Amplitude');

figure('Name','OFDM Signal after IFFT');
plot(real(ifftData(:,1)),'LineWidth',1.5);
grid on;
title('OFDM Signal after IFFT');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Frequency Spectrum');
plot(freqSpec,'LineWidth',1.5);
grid on;
title('Frequency Spectrum');
xlabel('Frequency Bin');
ylabel('Magnitude');

figure('Name','Signal with Cyclic Prefix');
plot(real(ofdmSignal(:,1)),'LineWidth',1.5);
grid on;
title('Signal with Cyclic Prefix');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Serialized Transmitted Signal');
plot(real(txSignal(1:300)),'LineWidth',1.5);
grid on;
title('Serialized Transmitted Signal');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Received Signal after AWGN');
plot(real(rxSignal(1:300)),'LineWidth',1.5);
grid on;
title('Received Signal after AWGN');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','After CP Removal');
plot(real(rxMatrix(:,1)),'LineWidth',1.5);
grid on;
title('After CP Removal');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Recovered Signal after FFT');
plot(real(fftData(:,1)),'LineWidth',1.5);
grid on;
title('Recovered Signal after FFT');
xlabel('Sample Index');
ylabel('Amplitude');

figure('Name','Demodulated Output Bits');
stem(demodData(1:50),'filled');
grid on;
title('Demodulated Output Bits');
xlabel('Bit Index');
ylabel('Bit Value');

figure('Name','Bit Error Rate');
bar(ber);
grid on;
title('Bit Error Rate');
ylabel('BER');

%% FINAL CONSTELLATION DIAGRAM
figure;
scatterplot(receivedSymbols);
title('Final Received QPSK Constellation');
clc;
clear;
close all;

%% PARAMETERS
N = 64;                  % Number of OFDM subcarriers
cp_len = 16;             % Cyclic prefix length
numSymbols = 1000;       % Number of OFDM symbols
M = 4;                   % QPSK
snr_db = 0:2:20;         % SNR range

ber = zeros(size(snr_db));

%% RANDOM DATA GENERATION
numBits = numSymbols * N * log2(M);
data = randi([0 1], numBits, 1);

%% QPSK MODULATION
modData = pskmod(data, M, pi/4, 'InputType', 'bit');

%% SERIAL TO PARALLEL
modDataMatrix = reshape(modData, N, []);

%% OFDM MODULATION USING IFFT
ifftData = ifft(modDataMatrix, N);

%% CYCLIC PREFIX ADDITION
cp = ifftData(end-cp_len+1:end, :);
ofdmSignal = [cp; ifftData];

%% SERIAL CONVERSION
txSignal = ofdmSignal(:);

for s = 1:length(snr_db)

    %% AWGN CHANNEL
    rxSignal = awgn(txSignal, snr_db(s), 'measured');

    %% RECEIVER SIDE

    %% PARALLEL CONVERSION
    rxMatrix = reshape(rxSignal, N + cp_len, []);

    %% REMOVE CYCLIC PREFIX
    rxMatrix = rxMatrix(cp_len+1:end, :);

    %% FFT OPERATION
    fftData = fft(rxMatrix, N);

    %% PARALLEL TO SERIAL
    receivedSymbols = fftData(:);

    %% QPSK DEMODULATION
    demodData = pskdemod(receivedSymbols, M, pi/4, 'OutputType', 'bit');

    %% BER CALCULATION
    [~, ber(s)] = biterr(data, demodData);
end

%% BER PLOT
figure;
semilogy(snr_db, ber, 'LineWidth', 2);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate');
title('BER vs SNR for OFDM using FFT/IFFT');

  %% CONSTELLATION DIAGRAM 
figure;
scatterplot(receivedSymbols);
title('Received QPSK Constellation');
