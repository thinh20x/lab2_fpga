% Đọc file âm thanh
[audio_data, Fs] = audioread('..\mems\wav_files\sine_in.wav');

% Tính FFT
N = length(audio_data);
fft_result = fft(audio_data);
magnitude = abs(fft_result);
f = (0:N-1)*(Fs/N);

% Hiển thị phổ tần số
half_range = 1:floor(N/2);
plot(f(half_range), magnitude(half_range));
title('Phổ tần số của file âm thanh');
xlabel('Tần số (Hz)');
ylabel('Biên độ');

