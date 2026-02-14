aws --version                       // install aws cli from chatgpt 

terraform --version                 // install terraform from chatgpt

terraform init                     // used for install provider

terraform plan                     // used for dry run

terraform apply --auto-approve     //used for excution the resources and manufest file
                                   // instance + security group created and jenkins + docker+ SonarQube + Trivy

 sudo systemctl status jenkins      // to verify jenkins

 http://ip :8080/          // jenkins

 http://ip :9000/          // sonarqubs user,pass : admin,admin                              // used for code quality analys

jenkins pluggins
Manage Jenkins > pugins > avlableplugins 
1) eclipse temurin installer // select req java version
2) pipeline: stage view      // show stage wise excution on plugin
3) sonarqube scanner         // scan the code , code quality analysis
4) nodejs                    // becouse our app is node js
5) owasp Dependency-Check    // 
6) docker related named all pluguns should install  // 

Manage Jenkins > tools > 
1) jdk : jdk17 > install automatically > installfrom adoptuim.net > jdk-17.0.11+9 // jdk17 bcz of jenkins file consist in repo

2) sonarqube scanner installation : add > name: sonar-scanner > install automatically : select latest version avlable // sonar-scanner bcz of jenkins file consist in repo

3) nodejs:  add > name:node23 > installautometically > latest 23.0.0          // node23 bcz of jenkins file consist in repo

4) dockerinstallation : add > name: docker > installautomatically> download from docker.com > latest // docker bcz of jenkins file consist in repo

5) dependency-check installation: add> name: DP-Check > installautometically > add installer > installfromgithub.com > select latest version // DP-Check bcz of jenkins file consist in repo


create sonarqubetoken and configure with jenkins  //sonarqube configure code quality analyes repote gives to jenkins dashbord 

configuresonarqube:
1) open sonarqube > administation > sec > users > tokens> click on threedot > name: token > experation ex: 30 > generate 
> "copey sonarqube token " 

connect with jenkins:
2) open jenkins > manage jenkins > system config: security: credencal > global >add credencal >kind : secrate text 
> secrate : "past sonarqube token"
> id : Sonar-token > create    //Sonar-token bcz jenkins file consist

create webhook sonarqube:
3) goto sonarqube dashboard > administation >configuration > webhook > createweb hook > name: jenkins > url : past jenkins utl/sonarqube-webhook/    //simmular to github web hook

configure sonarqube url in jenkins:
4) managejenkins> stm config> system > sonarqube servers> name: sonar-server > server url : past sonarqube url no / > server authentication token : sonar-token > applay&save


configur docker hub credentials: 
managejenkins> security > credientials > global > add credentals > username :vignesh0777 > password : Vignesh123 > id : docker-creds > create
//docker-creds bcz jenkins file consist
//bcz push image to docker hub


build a job :
jenkins dashboad > clink on new item > name : Swiggy-app > pipeline > ok
click on pipeline > copey fron git repo jenkins pipeline > apply and save//before that you have to verify that your git hub repo 

click on --- build now ---