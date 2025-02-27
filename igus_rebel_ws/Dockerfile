# Use ROS 2 Jazzy as the base image
FROM ros:jazzy

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists and install required utilities
RUN apt-get update && apt-get install -y curl gnupg2 lsb-release

# Add ROS 2 GPG key manually
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | apt-key add -

# Update and install required packages
RUN apt-get update && apt-get install -y ros-jazzy-ros-base

# Install dependencies
RUN apt-get update && apt-get install -y \
    ros-jazzy-ros-base \
    && rm -rf /var/lib/apt/lists/*

# Set up the workspace
WORKDIR /ros_ws

# Copy package source files
COPY ./src ./src

# Install dependencies
RUN apt-get update && rosdep update && \
    rosdep install --from-paths src --ignore-src -r -y

# Build the workspace
RUN /bin/bash -c "source /opt/ros/jazzy/setup.bash && colcon build"

# Source the workspace
RUN echo "source /ros_ws/install/setup.bash" >> ~/.bashrc

# Set default command
CMD ["/bin/bash"]
