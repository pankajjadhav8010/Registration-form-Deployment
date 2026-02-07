# Registration-form-Deployment
# Registration Form Deployment using MySQL on AWS EC2 with LEMP Stack
This project demonstrates the deployment of a user registration form integrated with a MySQL database, hosted on an AWS EC2 instance using the LEMP Stack (Linux, Nginx, MySQL, and PHP).

## Project Objectives
* Design and develop a user registration form.

* Integrate form data with a MySQL database.

* Deploy the application on a cloud-based AWS EC2 instance.

## Prerequisites
* AWS account with EC2 access

* Key pair for SSH

* Basic knowledge of terminal commands and AWS

* MySQL and PHP experience (preferred)

## Project Setup & Deployment Steps
### Step 1: Launch an AWS EC2 Instance
Go to AWS Management Console → Search for EC2.

* Under Instances, click Launch Instance.

  #### Configure:

* AMI: Amazon Linux 2 AMI (Free Tier eligible)

![](./images/img%20ami.png)

* Instance type: t2.micro
![](./images/instance%20type.png)
* Key pair: Create/use existing one

* Security group: Allow ports 22 (SSH) and 80 (HTTP)

* Click Launch Instance

![](./images/Screenshot%200.png)


### Step 2: SSH into EC2 Instance
##### bash
* ssh -i "your-key.pem" ec2-user@your-public-ec2-dns
* Switch to superuser:
![]()

##### bash
*  sudo -i

### Step 3: Setup LEMP Environment
 * Create lemp.sh Script
  ##### bash
* vim lemp.sh

     ![](./images/img00.jpg)

* Paste the following code:
<a href="./lemp.sh">Lemp.sh</a>
* Make the script executable:
##### bash
* chmod +x lemp.sh
* Run the script:
![](./images/img%2001.jpg)
##### bash
* ./lemp.sh


#### Check service status:
##### bash
* systemctl status nginx mariadb php-fpm

### Step 4: Create the HTML Signup Form
##### bash
* vim /usr/share/nginx/html/signup.html
![](./images/img%2007.jpg)

* Paste the following code:<a href="./singup.html"> Signup.html</a>

* Save and exit the file.

### Step 5: Create the PHP Script to Handle Form Submission
##### bash
* vim /usr/share/nginx/html/submit.php
![](./images/img%2008.jpg)

* Paste the following code:<a href="./submit.php"> Submit.php</a>

* Save and exit the file.

### Step 6: Setup the MySQL Database
###### Login to MySQL:
##### bash
* mysql -u root -p

![](./images/img%2010.jpg)
##### Set root password if not already:

#### sql

* ALTER USER 'root'@'localhost' IDENTIFIED BY 'your_root_password';
![](./images/img%2009.jpg)
* exit;
#### Create a new database and user:
#### sql
* CREATE DATABASE signup;
#### sql
USE signup;
#### sql
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20),
    email VARCHAR(100),
    website VARCHAR(255),
    comment VARCHAR(100),
    gender VARCHAR(10)
);

![](./images/img12.jpg)

![](./images/img%2014.jpg)

#### sql
* exit
### Step 7: Configure PHP to Connect to MySQL
##### bash
sudo yum install php8.4-mysqlnd.x86_64
![](./images/img%2015.jpg)

### Step 8: Restart Services
##### bash
* sudo systemctl restart nginx
* sudo systemctl restart mariadb
* sudo systemctl restart php-fpm

### Final Output
#### Open in browser:
http://your-ec2-public-ip/signup.html

![](./images/Screenshot%201.png)

![](./images/screenshot%202.png)


![](./images/Screenshot%203.png)
