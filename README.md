# testworkshop



## Ön kurulum Adımları

### 1- VirtualBox Ubuntu Server 20.04 Kurulumu
İlk olarak VirtualBox üzerinde Ubuntu kurulumu yapmak için gerekli olan ISO dosyası indirilir.
- [ ] [Ubuntu Server 20.04](https://releases.ubuntu.com/focal/) 

Daha sonra bu ISO dosyası ile 


### 2-Network ve Proxy Ayarları


### 2.1-Proxy Ayarları
Host makinasında bulunan /etc dosyasının altındaki environment dosyasında aşağıdaki gibi değiştirilmelidir.
```
root@testwork:/etc# cat environment 
PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"
HTTP_PROXY="http://10.0.2.2:3128/"
HTTPS_PROXY="http://10.0.2.2:3128/"
FTP_PROXY="http://10.0.2.2:3128/"
NO_PROXY="localhost,127.0.0.1"

```
Host makinasında bulunan /etc/apt/apt.conf.d dosyası altında 95proxies isimli dosya oluşturulmalı
ve içerisi aşağıdaki gibi düzenlenmelidir.Bu sayede Bridge Network ile bağlı VM proxy kullanarak 
apt komutlarını kullanabilir.
```
Acquire::http::Proxy "http://192.168.56.1:3128";
Acquire::https::Proxy "http://192.168.56.1:3128";

```

Host makinasında bulunan /etc/docker dosyasının altındaki daemon.json dosyası içine DNS ayarları 
eklenmelidir.
```
root@testwork:/etc/docker# cat daemon.json 
{
  "dns": ["8.8.8.8", "1.1.1.1"]
}

```

### 3-Gitlab kurulumu




### 4-Gitlab Runner kurulumu


İlk olarak Gitlab-Runner kurulumu için gerekli olan repo aşağıdaki şekilde eklenir. 

```
curl -L "https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh" | sudo bash

```

Aşağıdaki komut ile Gitlab-Runner'ın en son versiyonu yüklenir.
```
sudo apt-get install gitlab-runner

```
Kurulumdan sonra Gitlab-Runner versiyonu doğrulanır.
```
sudo gitlab-runner -version
Version:      18.3.1
Git revision: 5a021a1c
Git branch:   18-3-stable
GO version:   go1.24.4 X:cacheprog
Built:        2025-09-04T15:24:16Z
OS/Arch:      linux/amd64

```

## Uygulamanın Çalıştırılması

-----------------------------------------

To make it easy for you to get started with GitLab, here's a list of recommended next steps.

Already a pro? Just edit this README.md and make it your own. Want to make it easy? [Use the template at the bottom](#editing-this-readme)!

## Add your files

- [ ] [Create](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#create-a-file) or [upload](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#upload-a-file) files
- [ ] [Add files using the command line](https://docs.gitlab.com/topics/git/add_files/#add-files-to-a-git-repository) or push an existing Git repository with the following command:

```
cd existing_repo
git remote add origin https://gitlab.com/kaanabb/testworkshop.git
git branch -M main
git push -uf origin main
```

## Integrate with your tools

- [ ] [Set up project integrations](https://gitlab.com/kaanabb/testworkshop/-/settings/integrations)

## Collaborate with your team

- [ ] [Invite team members and collaborators](https://docs.gitlab.com/ee/user/project/members/)
- [ ] [Create a new merge request](https://docs.gitlab.com/ee/user/project/merge_requests/creating_merge_requests.html)
- [ ] [Automatically close issues from merge requests](https://docs.gitlab.com/ee/user/project/issues/managing_issues.html#closing-issues-automatically)
- [ ] [Enable merge request approvals](https://docs.gitlab.com/ee/user/project/merge_requests/approvals/)
- [ ] [Set auto-merge](https://docs.gitlab.com/user/project/merge_requests/auto_merge/)

## Test and Deploy

Use the built-in continuous integration in GitLab.

- [ ] [Get started with GitLab CI/CD](https://docs.gitlab.com/ee/ci/quick_start/)
- [ ] [Analyze your code for known vulnerabilities with Static Application Security Testing (SAST)](https://docs.gitlab.com/ee/user/application_security/sast/)
- [ ] [Deploy to Kubernetes, Amazon EC2, or Amazon ECS using Auto Deploy](https://docs.gitlab.com/ee/topics/autodevops/requirements.html)
- [ ] [Use pull-based deployments for improved Kubernetes management](https://docs.gitlab.com/ee/user/clusters/agent/)
- [ ] [Set up protected environments](https://docs.gitlab.com/ee/ci/environments/protected_environments.html)

***

