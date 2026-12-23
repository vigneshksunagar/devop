DEVOPS LAB — BCSDL506
EXPERIMENT 1 — GIT SOURCE CODE MANAGEMENT
AIM: To create a Git repository, track and commit files, create branches, switch between branches, merge changes and resolve merge conflicts.
REQUIREMENTS:
•	Git and Git Bash
•	VS Code or any text editor
1. Configure Git
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
git config --global --list
2. Create a repository
mkdir GitExperiment
cd GitExperiment
git init
Create add.py:
def add(a, b):
print(a + b)
add(10, 20)
Add and commit the file on the original branch:
python add.py
git add .
git commit -m "First commit"
git log --oneline
Output:
30
3. Create two branches
git branch b1
git branch b2
git branch
4. Switch to branch b1 and commit changes
git checkout b1
Modify add.py:
def add(a, b):
print(a + b + 10)
add(10, 20)
Commit the changes:
git add .
git commit -m "Changes in b1"
5. Switch to branch b2 and commit changes
git checkout b2
Modify add.py:
def add(a, b):
print(a + b + 20)
add(10, 20)
Commit the changes:
git add .
git commit -m "Changes in b2"
6. Switch to the original branch
If your original branch is master:
git checkout master
If it is main:
git checkout main
7. Merge branches and resolve conflict
Merge the first branch:
git merge b1
Merge the second branch:
git merge b2
Git should report a conflict because both branches changed the same line.
Open add.py and replace everything with:
def add(a, b):
print(a + b + 10 + 20)
add(10, 20)
Save the file and complete the merge:
git add add.py
git commit -m "Resolve merge conflict"
git status
git log --oneline --graph --all
Output:
60
RESULT: A Git repository was created, two branches were created, changes were committed separately, and merge conflicts were resolved successfully.
───────────────────────────────────────────────────────








EXPERIMENT 2 — MAVEN BUILD AND DEPENDENCY MANAGEMENT
AIM: To create a Maven Java project, add dependencies, read JSON data, connect Java to MySQL, run a unit test and package the project.
REQUIREMENTS:
•	JDK 21
•	Eclipse with Maven support or Apache Maven
1. Create Maven project
In Eclipse:
1.	Select File → New → Maven Project.
2.	Select maven-archetype-quickstart
3.	Enter:
Group Id: com.example
Artifact Id: devops-maven
Version: 1.1
4.	Click Finish.
2. Add JSON dependency
Open pom.xml and add inside <dependencies>:
<dependency>
<groupId>com.googlecode.json-simple</groupId>
<artifactId>json-simple</artifactId>
<version>1.1.1</version>
</dependency>
Save and update the Maven project.
3. Create student.json
Location:
src/main/resources/student.json
Code:
{
"firstname": "Mohammed safwaan",
"lastname": "Khamer"
}
4. Create ReadJSON.java
Location:
src/main/java/com/example/ReadJSON.java
Code:
package com.example;
import java.io.*;
import org.json.simple.*;
import org.json.simple.parser.*;
public class ReadJSON {
public static void main(String[] args) throws Exception {
JSONParser p = new JSONParser();
JSONObject obj = (JSONObject) p.parse(
new FileReader("src/main/resources/student.json")
);
System.out.println("First Name: " + obj.get("firstname"));
System.out.println("Last Name: " + obj.get("lastname"));
}
}
5. Run the program
Right-click ReadJSON.java → Run As → Java Application.
Output:
First Name: Mohammed safwaan
Last Name: Khamer
RESULT: Maven project was created, JSON dependency was added and JSON data was successfully read.
NOTE: The supplied material contains only the JSON-reading section. MySQL, unit testing and packaging code were not provided.
───────────────────────────────────────────────────────


















EXPERIMENT 3 — DOCKER CONTAINERIZATION
AIM: To create a Docker image, run a container using Apache HTTP Server, display an HTML page and push the image to Docker Hub.
REQUIREMENTS:
•	Docker Desktop
•	Docker Hub account
•	Internet connection
1. Start Docker
Open Docker Desktop and wait until Docker Engine is running.
Check:
docker --version
2. Create project folder
mkdir clockproject
cd clockproject
3. Create index.html
<!DOCTYPE html>
<html>
<head>
<title>Clock Project</title>
</head>
<body>
<h1>Welcome to Docker</h1>
<p>My first containerized web application.</p>
</body>
</html>
4. Create Dockerfile
Create a file named Dockerfile without an extension.
FROM httpd:latest
COPY index.html /usr/local/apache2/htdocs/index.html
5. Build Docker image
docker build -t clockproject .
docker images
6. Run container
docker run -d --name clock1 -p 9090:80 clockproject
docker ps
7. Open website
Open Chrome and enter:
http://localhost:9090
Expected output:
Welcome to Docker
My first containerized web application.
8. Login to Docker Hub
docker login
Enter your Docker Hub credentials when prompted.
9. Tag the image
Replace YOUR_USERNAME with your Docker Hub username.
docker tag clockproject YOUR_USERNAME/clockproject:latest
10. Push image
docker push YOUR_USERNAME/clockproject:latest
11. Useful Docker commands
docker images
docker ps
docker ps -a
docker stop clock1
docker rm clock1
docker rmi clockproject
RESULT: Docker image was created using Apache HTTP Server, the container was run, the website was accessed and the image was pushed to Docker Hub.
───────────────────────────────────────────────────────











EXPERIMENT 4 – INFRASTRUCTURE AS CODE USING TERRAFORM
Aim: To create, modify, verify and destroy a Docker Nginx container and network using Terraform.
1. Requirements
•	Docker Desktop
•	Terraform
•	CMD
•	Internet connection
2. Start Docker and Check Installation
Open Docker Desktop and wait until Docker Engine is running.
docker --version
terraform --version
If Terraform is not installed:
winget install Hashicorp.Terraform
3. Create Project
mkdir C:\terraform-lab
cd C:\terraform-lab
notepad main.tf
Paste this code into main.tf:
main.tf
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_network" "lab_net" {
  name = "vvce_iac_network"
}

resource "docker_container" "web" {
  name  = "vvce-web-server"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8081
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}
Save and close Notepad.
4. Initialize Terraform
terraform init
5. Create Resources
terraform plan
terraform apply -auto-approve
Expected output:
Apply complete!
Resources: 3 added, 0 changed, 0 destroyed.
6. Verify Resources
Open Chrome:
http://localhost:8081
Expected: Welcome to nginx!
Check using CMD:
docker ps
docker network ls
terraform state list
7. Modify Port (8081 to 8082)
notepad main.tf
Change:
external = 8081
To:
external = 8082
Save the file and execute:
terraform apply -auto-approve
Terraform will replace the existing container with one using port 8082.
8. Verify Modified Port
Open Chrome:
http://localhost:8082
Expected: Welcome to nginx!
9. Destroy Resources
terraform destroy -auto-approve
Expected output:
Destroy complete!
RESULT
Successfully created, modified, verified and destroyed a Docker Nginx container and network using Terraform.
________________________________________










EXPERIMENT 5 — CONTAINER ORCHESTRATION AND SCALING WITH KUBERNETES
AIM: To deploy a containerized application using Kubernetes Deployment and Service manifests and demonstrate scaling and automatic recovery.
REQUIREMENTS:
•	Docker Desktop Kubernetes or Minikube
•	kubectl
•	Internet connection
1. Check Kubernetes cluster
kubectl version --client
kubectl cluster-info
kubectl get nodes
Continue when the node status is Ready.
2. Create project folder
mkdir Kubernetes
cd Kubernetes
3. Create deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
name: web-app-deployment
spec:
replicas: 3
selector:
matchLabels:
app: web-app
template:
metadata:
labels:
app: web-app
spec:
containers:
- name: web-app
image: traefik/whoami:latest
ports:
- containerPort: 80
4. Create service.yaml
apiVersion: v1
kind: Service
metadata:
name: web-app-service
spec:
type: ClusterIP
selector:
app: web-app
ports:
- protocol: TCP
port: 80
targetPort: 80
IMPORTANT: The Service selector app: web-app must match the Pod label in the Deployment.
5. Apply manifests
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
6. Check Pods and Services
kubectl get pods
kubectl get deployments
kubectl get services
kubectl get pods -o wide
Three Pods should be created.
7. Check Service endpoints
kubectl get endpointslices -l kubernetes.io/service-name=web-app-service
8. Start temporary test client
kubectl run test-client --image=curlimages/curl:latest --restart=Never -it --rm -- sh
9. Send 20 HTTP requests
Run inside the test-client shell:
for i in $(seq 1 20); do
echo "Request $i"
curl -s http://web-app-service
echo
done
The response displays the hostname of the Pod handling the request.
10. Check Pod availability
Open another terminal:
kubectl get pods
To inspect a Pod:
kubectl describe pod POD_NAME
Replace POD_NAME with an actual Pod name.
11. Send continuous requests
Inside the test-client shell:
while true; do
curl -s http://web-app-service
echo
sleep 1
done
Press Ctrl + C to stop.
Then type:
exit
The temporary test client is removed because --rm was used.
12. Scale Deployment
kubectl scale deployment web-app-deployment --replicas=5
kubectl get deployment
kubectl get pods
Wait until five Pods are Ready.
13. Test automatic recovery
List the Pods:
kubectl get pods
Delete one Pod:
kubectl delete pod POD_NAME
Watch the Pods:
kubectl get pods -w
The Deployment creates a replacement Pod to maintain five replicas.
Press Ctrl + C to stop watching.
14. Clean up
kubectl delete -f service.yaml
kubectl delete -f deployment.yaml
───────────────────────────────────────────────────────












EXPERIMENT 6 – AUTOMATED FUNCTIONAL TESTING USING SELENIUM WEBDRIVER AND JAVA
AIM
To test the login page automatically using Selenium WebDriver and Java.
1. Create Maven Project
In Eclipse, follow these steps:
1.	Go to File → New → Other → Maven → Maven Project.
2.	Select maven-archetype-quickstart.
3.	Enter the following details:
Field	Value
Group Id	com.vvce.lab
Artifact Id	selenium-demo
Package	com.vvce.lab.selenium_demo
4.	Click Finish.
2. Add Dependency
Add the following dependency inside the <dependencies> section of pom.xml.
<dependency>
    <groupId>org.seleniumhq.selenium</groupId>
    <artifactId>selenium-java</artifactId>
    <version>4.21.0</version>
</dependency>
Save the file and select Maven → Update Project.
3. Create LoginTest.java
Create a Java class named LoginTest inside the package com.vvce.lab.selenium_demo.
Enter the following code:


import java.time.Duration;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class LoginTest {
    public static void main(String[] args) throws Exception {
        WebDriver d = new ChromeDriver();
        d.manage().window().maximize();
        d.get("https://iqacvvce.co.in/devops/index.php");
        WebDriverWait wait = new WebDriverWait(d, Duration.ofSeconds(10));
        wait.until(ExpectedConditions.visibilityOfElementLocated(
            By.cssSelector("input[placeholder*='4VV']") )).sendKeys("4VV25CS418");
        d.findElement(By.cssSelector("input[type='password']"))
         .sendKeys("Abhi@333", Keys.ENTER);
        Thread.sleep(3000);
        System.out.println("Login test executed successfully");
        System.out.println("Page Title: " + d.getTitle());
        d.quit();
    }
}
Replace YOUR_USN and YOUR_PASSWORD with your valid login credentials.
4. Run LoginTest.java
1.	Open Eclipse.
2.	Right-click LoginTest.java.
3.	Select Run As → Java Application.
4.	Chrome browser opens automatically.
5.	Selenium enters the USN and password and clicks the Login button.
EXPECTED OUTPUT
Chrome Browser:
•	VVCE DevOps login page opens.
•	USN is entered.
•	Password is entered.
•	Login button is clicked.
Eclipse Console:
Page Title: [Website page title]
The actual page title depends on the website.
RESULT
Successfully performed automated functional testing of the VVCE DevOps login page using Selenium WebDriver and Java.
IMPORTANT NOTES
1.	Install Google Chrome.
2.	Add the Selenium dependency in pom.xml.
3.	Use your own valid USN and password.
4.	Keep the internet connection active.
5.	Run LoginTest.java as a Java Application.
6.	The website must be accessible while running the program.
Successful login depends on valid credentials and the website's current login requirements.

EXPERIMENT 7 – CI PIPELINE AUTOMATION USING JENKINS AND GITHUB WEBHOOKS
AIM: To create a Jenkins pipeline that automatically executes whenever code is pushed to GitHub using webhooks.
REQUIREMENTS:
•	Jenkins
•	GitHub account
•	Git and Python
•	GitHub Integration Plugin
•	LocalTunnel
•	Internet connection
1. Create GitHub Repository
1.	Open GitHub and click New Repository.
2.	Enter the repository name as DevOps7.
3.	Create the repository.
4.	Create the following two files.
File 1: first.py
print("Hello from Jenkins CI Pipeline")
File 2: Jenkinsfile
pipeline {
    agent any

    stages {
        stage('Run Python') {
            steps {
                bat 'py first.py'
            }
        }
    }
}
5. Commit both files to the main branch.
2. Start Jenkins
1.	Open Jenkins: http://localhost:8080.
2.	Log in using your credentials.
3.	Make sure Jenkins is running.
3. Install Required Plugin
1.	Go to Manage Jenkins → Plugins.
2.	Search for GitHub Integration.
3.	Install the plugin.
4.	Restart Jenkins if required.
4. Create Jenkins Pipeline
1.	Open Jenkins Dashboard.
2.	Click New Item.
3.	Enter the name DevOps7.
4.	Select Pipeline and click OK.
5.	Under Build Triggers, select GitHub hook trigger for GITScm polling.
5. Configure GitHub Repository
Under the Pipeline section:
1.	Definition: Pipeline script from SCM.
2.	SCM: Git.
3.	Repository URL: Enter your GitHub repository URL.
4.	Branch: */main.
5.	Script Path: Jenkinsfile.
6.	Click Save.
6. Configure GitHub Webhook
1.	Open Command Prompt.
2.	Execute:
npx localtunnel --port 8080
3.	Copy the generated HTTPS URL.
4.	Keep the terminal open.
5.	Open your GitHub repository.
6.	Go to Settings → Webhooks → Add webhook.
7.	Enter the Payload URL:
YOUR-HTTPS-URL/github-webhook/
8.	Content type: application/json.
9.	Select Just the push event.
10.	Click Add webhook.
7. Test Automatic Build
1.	Open your GitHub repository.
2.	Edit first.py.
3.	Commit the changes.
4.	Open Jenkins Dashboard.
5.	Check whether a new build starts automatically.
6.	Open Console Output to verify execution.
EXPECTED OUTPUT:
Hello from Jenkins CI Pipeline
Finished: SUCCESS
RESULT: Successfully created a Jenkins CI pipeline integrated with GitHub webhooks to automatically execute whenever code is pushed to GitHub.
NOTE: Jenkins must have Python installed and accessible through PATH. The Jenkins agent must be Windows because the Jenkinsfile uses bat.












EXPERIMENT 8 – REST API TESTING WITH POSTMAN AND DOCKER
AIM
To deploy a REST API using Docker and test GET, POST, PUT, and DELETE operations using Postman.
REQUIREMENTS
•	Docker Desktop
•	Postman Desktop
•	Internet connection
•	Windows Command Prompt (CMD)
1. Start Docker Desktop
1.	Open Docker Desktop.
2.	Wait until Docker Engine shows Running.
3.	Open Command Prompt.
2. Download the Docker Image
Execute the following command:
docker pull anilkumarbh/abh-json:1.0
Wait until the image is downloaded successfully.
3. Run the Docker Container
First, remove any existing container with the same name:
docker rm -f devops-api
If the container does not exist, ignore the error message.
Now start the container:
docker run -d --name devops-api -p 4000:3000 anilkumarbh/abh-json:1.0
Check whether the container is running:
docker ps
The container named devops-api should appear in the list.
4. Get and Verify the API Link
The API link is:
http://localhost:4000/posts
1.	Open Google Chrome.
2.	Paste the API link into the address bar.
3.	Press Enter.
4.	The JSON post details should appear on the screen.
This confirms that the API is running.
5. Open Postman
1.	Open Postman Desktop.
2.	Click New HTTP Request.
3.	Select the required HTTP method.
4.	Enter the API URL.
5.	Click Send.
6.	Check the response and status code.
6. Perform API Operations
A. POST – Create a New Post
Method: POST
URL: http://localhost:4000/posts
1.	Select Body → raw → JSON.
2.	Enter the following data:
{
  "title": "DevOps Lab Exam",
  "body": "Testing POST via Docker",
  "userId": 1
}
3.	Click Send.
Expected status: 201 Created
Note the ID returned in the response. Use that ID in the following operations. For a fresh container, it will usually be 2.
B. GET – Retrieve All Posts
Method: GET
URL: http://localhost:4000/posts
1.	Click Send.
2.	The response displays all available posts.
Expected status: 200 OK
C. GET – Retrieve a Specific Post
Method: GET
URL: http://localhost:4000/posts/2
Replace 2 with the ID returned by your POST request if it is different.
1.	Click Send.
2.	The details of the selected post will appear.
Expected status: 200 OK
D. PUT – Update an Existing Post
Method: PUT
URL: http://localhost:4000/posts/2
1.	Select Body → raw → JSON.
2.	Enter the following data:
{
  "title": "Updated Local Post",
  "body": "Updated via PUT",
  "userId": 1
}
3.	Click Send.
4.	The post details should be updated.
Expected status: 200 OK
E. DELETE – Delete a Post
Method: DELETE
URL: http://localhost:4000/posts/2
1.	Click Send.
2.	The selected post will be deleted.
Expected status: 200 OK
F. Verify Deleted Post
Method: GET
URL: http://localhost:4000/posts/2
1.	Click Send.
2.	Verify that the post is no longer available.
Expected status: 404 Not Found
This confirms that the post has been deleted.
7. Verify Test Results
For each request:
1.	Open the Scripts or Tests section in Postman.
2.	Select Post-response (or Tests in older Postman versions).
3.	Add the appropriate status-code test.
For POST:
pm.test("Status 201", () => pm.response.to.have.status(201));
For successful GET, PUT and DELETE:
pm.test("Status 200", () => pm.response.to.have.status(200));
For GET after DELETE:
pm.test("Status 404", () => pm.response.to.have.status(404));
4.	Click Send again.
5.	Check the Test Results section.
6.	The tests should show PASS.
8. Stop and Remove the Container
After completing the experiment, execute:
docker rm -f devops-api
This stops and removes the Docker container.
EXPECTED OUTPUT
Operation	Expected Status
POST – Create	201 Created
GET – All Posts	200 OK
GET – Specific Post	200 OK
PUT – Update	200 OK
DELETE – Remove	200 OK
GET – Deleted Post	404 Not Found
RESULT
Successfully deployed a REST API using Docker and tested POST, GET, PUT, and DELETE operations using Postman. Verified the API responses and status codes successfully.
SCREENSHOTS TO ATTACH
1.	Docker image downloaded successfully.
2.	Docker container running (docker ps).
3.	API output in Chrome browser.
4.	POST request in Postman.
5.	GET request in Postman.
6.	PUT request in Postman.
7.	DELETE request in Postman.
8.	GET request showing 404 Not Found.
9.	Postman Test Results showing PASS.







EXPERIMENT 9 — JENKINS–SLACK INTEGRATION
AIM: To integrate Slack with Jenkins and receive automated build notifications.
REQUIREMENTS:
•	Jenkins installed and running
•	Slack workspace
•	Slack Notification Plugin
1. Create Slack workspace and channel
1.	Open Slack.
2.	Create a workspace or open an existing one.
3.	Create a channel named devop.
4.	Choose Public or Private.
2. Install Jenkins CI in Slack
1.	Open Slack → Apps.
2.	Search for Jenkins CI.
3.	Click Add to Slack.
4.	Select the devop channel.
5.	Click Add Jenkins CI Integration.
6.	Note the Team Subdomain and integration token.
Keep the token private.
3. Install Slack plugin in Jenkins
1.	Open Jenkins:
http://localhost:8080
2.	Go to Manage Jenkins → Plugins.
3.	Search for Slack Notification.
4.	Install the plugin.
4. Configure Slack in Jenkins
1.	Go to Manage Jenkins → System.
2.	Find the Slack section.
3.	Enter your Slack Workspace/Subdomain.
4.	Under Credentials, select Add → Jenkins.
5.	Enter:
Kind: Secret text
Secret: Your Slack integration token
ID: 123
6.	Click Create.
7.	Select the credential.
8.	Enter your channel:
#devop
9.	Click Test Connection.
10.	Save the configuration if successful.
5. Create a Jenkins job
1.	Go to Jenkins Dashboard → New Item.
2.	Enter a project name.
3.	Select Freestyle project.
4.	Click OK.
5.	Under Build Steps, select Execute Windows batch command.
For Linux/macOS, select Execute shell.
Enter:
java -version
6. Enable Slack notifications
1.	Under Post-build Actions, select Slack Notifications.
2.	Enable the required notifications:
o	Build Start
o	Success
o	Failure
o	Aborted
o	Unstable
o	Back to Normal
3.	Click Save.
7. Test notifications
1.	Open the Jenkins project.
2.	Click Build Now.
3.	Check the Console Output.
4.	Open Slack and check the #devop channel.
───────────────────────────────────────────────────────
EXPERIMENT 10 – AUTOMATED DOCKER IMAGE LIFECYCLE WITHIN JENKINS PIPELINES
AIM: To automate application execution, Docker image building, tagging and pushing using Jenkins pipelines and a local Docker Registry.
REQUIREMENTS:
•	Jenkins
•	Docker Desktop
•	Python
•	Git and GitHub account
•	Docker Registry
•	Git and Pipeline plugins
1. Start Docker Desktop and Registry
1.	Open Docker Desktop.
2.	Wait until Docker Engine is running.
3.	Open Command Prompt.
4.	Execute:
docker run -d -p 5000:5000 --restart=always --name local-registry registry:2
5. Check the container:
docker ps
2. Create GitHub Repository
1.	Open GitHub.
2.	Click New Repository.
3.	Enter the name Jenkins-Docker-CI.
4.	Create the repository.
5.	Create and upload the following three files.
File 1: app.py
print("anilkumar b h")
File 2: Dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
File 3: Jenkinsfile
pipeline {
    agent any

    stages {
        stage('Run App') {
            steps {
                bat 'python app.py'
            }
        }

        stage('Build Image') {
            steps {
                bat 'docker build -t localhost:5000/abh-app:1 .'
            }
        }

        stage('Push Image') {
            steps {
                bat 'docker push localhost:5000/abh-app:1'
            }
        }
    }
}
6. Commit all three files to the main branch.
3. Start Jenkins
1.	Open Jenkins: http://localhost:8080.
2.	Log in using your credentials.
3.	Make sure Jenkins is running.
4. Install Required Plugins
1.	Go to Manage Jenkins → Plugins.
2.	Search for Git integration plugin.
3.	Install it if not already installed.
4.	Ensure Pipeline plugin is installed.
5.	Restart Jenkins if required.
5. Create Jenkins Pipeline
1.	Open Jenkins Dashboard.
2.	Click New Item.
3.	Enter the name Jenkins-Docker-CI.
4.	Select Pipeline.
5.	Click OK.
6. Configure Pipeline
Under the Pipeline section:
1.	Definition: Pipeline script from SCM.
2.	SCM: Git.
3.	Repository URL: Enter your GitHub repository URL.
4.	Branch: */main.
5.	Script Path: Jenkinsfile.
6.	Click Save.
7.	Click Build Now.
7. Verify Docker Image
1.	Wait for Jenkins pipeline to complete.
2.	Open Chrome.
3.	Enter:
http://localhost:5000/v2/abh-app/tags/list
EXPECTED OUTPUT:
{
  "name": "abh-app",
  "tags": ["1"]
}
8. Pull and Run Docker Image
Open Command Prompt and execute:
docker rmi localhost:5000/abh-app:1
docker pull localhost:5000/abh-app:1
docker run --rm localhost:5000/abh-app:1
EXPECTED OUTPUT:
anilkumar b h
9. Verify Jenkins Output
1.	Open Jenkins Dashboard.
2.	Select Jenkins-Docker-CI.
3.	Open the latest build.
4.	Click Console Output.
5.	Verify that all pipeline stages are successful.
RESULT: Successfully created a Jenkins pipeline to execute a Python application, build and tag a Docker image, push it to a local Docker Registry, and pull and run the image.



"package cf.fc;

import java.time.Duration;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;

public class LoginTest {
    public static void main(String[] args) throws Exception {
        var d = new ChromeDriver();
        d.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        d.get("https://iqacvvce.co.in/devops/index.php");
        d.findElement(By.cssSelector("input[type='text'], input:not([type])")).sendKeys("661693052151");
        d.findElement(By.cssSelector("[type='password']")).sendKeys("VVCE_COLl_ALC3", Keys.ENTER);
        Thread.sleep(3000);
        System.out.println("Login test executed successfully\nPage Title: " + d.getTitle());
        d.quit();
    }
}
" does this short code have everthing matching this without a speck of difference? "package cf.fc;

import java.time.Duration;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;

public class LoginTest {
    public static void main(String[] args) throws Exception {
        var d = new ChromeDriver();
        d.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        d.get("https://iqacvvce.co.in/devops/index.php");
        d.findElement(By.cssSelector("input[type='text'], input:not([type])")).sendKeys("661693052151");
        d.findElement(By.cssSelector("[type='password']")).sendKeys("VVCE_COLl_ALC3", Keys.ENTER);
        Thread.sleep(3000);
        System.out.println("Login test executed successfully\nPage Title: " + d.getTitle());
        d.quit();
    }
}
"
