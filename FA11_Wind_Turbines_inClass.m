% There should be two people who worked on this code. Please put your names below:
% Name 1:
% Name 2:

%% Load Arduino
clear
power_arduino=???; %Load your Arduino here! HINT: we used this code in FA7 and FA10 so look back there for the function and inputs needed to load your arduino
close all; %Close all previous figure windows:

%% INA219 Initialization
% You can ignore all of this!
% This section initializes special connection to the INA219 Sensor and
% creates a device object.
addrs = scanI2CBus(power_arduino);
ina219_device = device(power_arduino,'I2CAddress',addrs{1});
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Collect Data

cumulative_time = 0; % Initialize the current time
cumulative_energy=0; % Stores all energy gathered

count=1; %Counter used for building arrays. 
while(cumulative_time<=10) %Runs for 10 seconds
    tic %Starts a timer
    [volt,amp]=GeneratorSensor_fast(ina219_device); %Gets the voltage and amperage from sensor
    time_step_size=toc; %stops the timer and stores in variable. Here we assue that the the sensor passing us data takes way longer than the rest of the loop. 

    time_vector(count) = cumulative_time; %Creates a time vector based on the real time it takes to run the loop
    
    power_vector(count)=???; %Creates power vector based on voltage and amperage data (P=VI) - find the correct variable names in the code for V and I to calculate Power
    
    cumulative_energy=cumulative_energy+???; %Increase scaler variable energy by area of next rectangle, here we are using E=P*t equation
    energy_vector(???)=cumulative_energy; %Stores the energy in a vector in the position count of this vector
    
    fprintf("Elapsed Time: %.3f Power: %.3f Energy: %.3f J\n\n",cumulative_time,volt*amp,cumulative_energy); %Outputs Time, Power, and Energy to command window

    cumulative_time=cumulative_time+time_step_size; %Increase scaler variable time_now by the current time step
    count=count+1; %Increase counter by one. Used for building arrays. 
end

%Create a plot of power vs time using all your best graphing practices!

figure(); %Opens a new figure window so as not to overwrite the previous one. 
%Create a plot of energy vs time using all your best graphing practices!
