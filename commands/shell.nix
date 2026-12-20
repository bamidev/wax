{ config, odooMajorVersion }:
''
  OPTS="-c wax/odoo.cfg --load=odoo_repl"

  if [ "$WAX_CONTAINERIZED_DB" == "1" ] && [ ${toString config.database.allow_containerization} == 1 ]; then
    OPTS+=" --db_host=127.0.0.1 --db_port=${toString config.database.container_port} --db_user=odoo"
  fi

  if [ ${toString odooMajorVersion} -lt 10 ]; then
    wax/venv/bin/python wax/repos/odoo/odoo.py shell $OPTS ''$@
  else
    wax/venv/bin/python wax/repos/odoo/odoo-bin shell $OPTS --load=odoo_repl ''$@
  fi
''
