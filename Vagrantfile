# -*- mode: ruby -*-
# vi: set ft=ruby :

# ──────────────────────────────────────────────────────────
# Vagrantfile — DevSecOps Self-Hosted GitHub Runner VM
# VM IP  : 192.168.56.10
# Apps   : Docker CE, Terraform, Git, GitHub Actions Runner
# Project: motor-x (devsecops-pipeline)
# ──────────────────────────────────────────────────────────

Vagrant.configure("2") do |config|

  # Base box: Ubuntu 22.04 LTS
  config.vm.box = "ubuntu/jammy64"
  config.vm.hostname = "devsecops-runner"

  # Static host-only IP so the app is reachable at 192.168.56.10:3000
  config.vm.network "private_network", ip: "192.168.56.10"

  # Forward guest port 3000 → host port 3000 (optional convenience)
  config.vm.network "forwarded_port", guest: 3000, host: 3000, auto_correct: true

  # VirtualBox settings
  config.vm.provider "virtualbox" do |vb|
    vb.name   = "devsecops-pipeline-vm"
    vb.memory = "2048"
    vb.cpus   = 2
  end

  # ── Shell provisioner ─────────────────────────────────────
  config.vm.provision "shell", inline: <<-SHELL
    set -euo pipefail
    export DEBIAN_FRONTEND=noninteractive

    echo "======================================================"
    echo " Provisioning DevSecOps Runner VM"
    echo "======================================================"

    # 1. Base packages
    apt-get update -y
    apt-get install -y ca-certificates curl gnupg lsb-release git jq unzip wget

    # 2. Docker CE
    echo ">>> Installing Docker CE..."
    mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
      | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
      https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
      | tee /etc/apt/sources.list.d/docker.list > /dev/null
    apt-get update -y
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    systemctl enable docker
    systemctl start docker
    usermod -aG docker vagrant      # run docker without sudo

    # 3. Terraform
    echo ">>> Installing Terraform..."
    wget -qO- https://apt.releases.hashicorp.com/gpg \
      | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
      https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
      | tee /etc/apt/sources.list.d/hashicorp.list > /dev/null
    apt-get update -y
    apt-get install -y terraform

    # 4. Node.js 16 (required by GitHub Actions runner to execute JS actions)
    echo ">>> Installing Node.js 16..."
    curl -fsSL https://deb.nodesource.com/setup_16.x | bash -
    apt-get install -y nodejs

    # 5. GitHub Actions runner directory
    echo ">>> Preparing GitHub Actions runner directory..."
    mkdir -p /home/vagrant/actions-runner
    chown -R vagrant:vagrant /home/vagrant/actions-runner

    echo "======================================================"
    echo " Provisioning complete!"
    echo " Docker  : $(docker --version)"
    echo " Node.js : $(node --version)"
    echo " Terraform: $(terraform --version | head -n1)"
    echo " VM IP   : 192.168.56.10"
    echo "======================================================"
  SHELL
end
