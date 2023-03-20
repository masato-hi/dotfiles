SUBSCRIPTS = $(shell find . -type f -name '*.bash' -not -path './.bash/completion/*')
SCRIPTS := .bash_aliases .bash_profile .bashrc .profile install

.PHONY: install
install: setup
	@./install

.PHONY: setup
setup:
	@if [ ! -d "$(HOME)/.asdf" ]; then git clone https://github.com/asdf-vm/asdf.git $(HOME)/.asdf; fi

.PHONY: mod
mod:
	@curl -s -o .bash/completion/docker.bash https://raw.githubusercontent.com/docker/docker-ce/master/components/cli/contrib/completion/bash/docker
	@curl -s -o .bash/completion/git.bash https://raw.githubusercontent.com/git/git/master/contrib/completion/git-completion.bash
	@curl -s -o .bash/completion/ansible.bash https://raw.githubusercontent.com/dysosmus/ansible-completion/master/ansible-completion.bash
	@curl -s -o .bash/completion/ansible-playbook.bash https://raw.githubusercontent.com/dysosmus/ansible-completion/master/ansible-playbook-completion.bash
	@curl -s -o .bash/completion/ansible-vault.bash https://raw.githubusercontent.com/dysosmus/ansible-completion/master/ansible-vault-completion.bash
	@curl -s -o .bash/completion/vagrant.bash https://raw.githubusercontent.com/hashicorp/vagrant/main/contrib/bash/completion.sh
	@curl -s -o .bash/prompt/git.sh https://raw.githubusercontent.com/git/git/master/contrib/completion/git-prompt.sh
	@curl -s -o .vim/colors/desert.vim https://raw.githubusercontent.com/fugalh/desert.vim/master/colors/desert.vim

.PHONY: lint
lint:
	shellcheck -x $(SCRIPTS) $(SUBSCRIPTS)
